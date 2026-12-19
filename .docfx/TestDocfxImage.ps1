#requires -Version 7.3
# Regression gate for the framework-view documentation image. With -Build, it first builds the image through
# BuildDocfxImage.ps1 and checks that the build leaves the working tree and temp directory as it found them.
[CmdletBinding()]
param(
    [string] $Image,
    [switch] $Build,
    [string] $Platform = 'linux/amd64,linux/arm64',
    [switch] $SkipLayout
)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

$builder = 'codebeltnet/docfx:2'
$views = 'net-11.0', 'net-10.0'
$failures = [Collections.Generic.List[string]]::new()
function Assert-That([bool] $Condition, [string] $Message) {
    if ($Condition) { Write-Host "  ok   $Message" } else { Write-Host "  FAIL $Message"; $failures.Add($Message) }
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$work = [IO.Directory]::CreateTempSubdirectory('savvyio-docfx-gate-').FullName
$server = $null
Push-Location $repoRoot
try {
    if (-not $Image) { $Image = "savvyio-docfx:$(minver -i -t v -v w)" }
    if ($Build) {
        Write-Host 'Build'
        $status = git status --porcelain --untracked-files=all
        $temp = @(Get-ChildItem ([IO.Path]::GetTempPath()) -Directory -Filter 'docfx-input-*'; Get-ChildItem ([IO.Path]::GetTempPath()) -Directory -Filter 'savvyio-docfx-tools-*').Name
        $timer = [Diagnostics.Stopwatch]::StartNew()
        & (Join-Path $PSScriptRoot 'BuildDocfxImage.ps1') -Platform $Platform
        Write-Host "  build completed in $([int]$timer.Elapsed.TotalSeconds) seconds"
        Assert-That ((@($status) -join "`n") -ceq (@(git status --porcelain --untracked-files=all) -join "`n")) 'working tree is unchanged by the build'
        Assert-That (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'run-actions'))) 'generated run-actions directory is removed'
        $after = @(Get-ChildItem ([IO.Path]::GetTempPath()) -Directory -Filter 'docfx-input-*'; Get-ChildItem ([IO.Path]::GetTempPath()) -Directory -Filter 'savvyio-docfx-tools-*').Name
        Assert-That ((@($temp) -join ',') -ceq (@($after) -join ',')) 'staging and tool directories are removed'
    }

    Write-Host "Serve $Image"
    $server = docker run --rm -d -p 127.0.0.1::8080 $Image
    $origin = 'http://' + (docker port $server 8080/tcp | Select-Object -First 1)
    $http = [Net.Http.HttpClient]::new([Net.Http.HttpClientHandler]@{ AllowAutoRedirect = $false })
    $http.Timeout = [TimeSpan]::FromSeconds(5)
    function Get-Page([string] $Path) {
        $response = $http.GetAsync("$origin$Path").GetAwaiter().GetResult()
        [pscustomobject]@{
            Status = [int]$response.StatusCode
            Location = "$($response.Headers.Location)"
            Body = $response.Content.ReadAsStringAsync().GetAwaiter().GetResult()
        }
    }
    for ($i = 0; ; $i++) {
        try {
            $status = (Get-Page '/').Status
            if ($status -eq 200) { break }
            throw "GET $origin/ returned HTTP $status during startup. Expected HTTP 200."
        } catch {
            if ($i -ge 20) { docker logs --tail 30 $server; throw }
        }
        Start-Sleep -Milliseconds 200
    }

    Write-Host 'Framework views'
    $manifest = (Get-Page '/framework-views.json').Body | ConvertFrom-Json
    Assert-That (($manifest.viewOrder -join ',') -eq ($views -join ',')) "views are $($views -join ', ')"
    Assert-That ($manifest.defaultView -eq 'net-11.0') '.NET 11 is the default view'
    Assert-That (($views | ForEach-Object { $manifest.views.$_.tfm }) -join ',' -eq 'net11.0,net10.0') 'views map to net11.0 and net10.0'
    Assert-That (@($manifest.views.psobject.Properties.Name).Count -eq 2) 'only two views are generated'
    $availability = $manifest.availability
    Assert-That ($availability.sets.Count -eq 1 -and ($availability.sets[0] -join ',') -eq ($views -join ',')) 'all APIs are shared by both views'
    # One page per metadata group proves that both API sections are generated for every view.
    $pages = [ordered]@{
        'Savvyio.Commands.CommandDispatcher' = '/api/dotnet'
        'Savvyio.Extensions.SavvyioOptionsExtensions' = '/api/extensions/dotnet'
    }
    foreach ($view in $views) {
        $directory = $manifest.views.$view.directory
        $xref = (Get-Page "/xrefmap.yml?view=$view").Body
        foreach ($uid in $pages.Keys) {
            $page = Get-Page "$($pages[$uid])/$uid.html?view=$view"
            Assert-That ($page.Status -eq 200 -and $page.Body.Contains("docfx:framework-directory`" content=`"$directory`"")) "$view serves its own copy of $uid"
            Assert-That ($page.Body.Contains('_examples"')) "$view renders the example for $uid"
            Assert-That ($xref.Contains($uid)) "$view includes the xref for $uid"
        }
    }

    Write-Host 'HTTP errors'
    Assert-That ((Get-Page '/api/dotnet/Savvyio.Commands.CommandDispatcher.html?view=net-9.0').Status -eq 400) 'unknown view returns 400'
    Assert-That ((Get-Page '/api/dotnet/Savvyio.DoesNotExist.html').Status -eq 404) 'missing API page returns 404'
    Assert-That ((Get-Page '/does-not-exist.html').Status -eq 404) 'missing conceptual page returns 404'
    Assert-That ((Get-Page '/_frameworks/net10/api/dotnet/Savvyio.Commands.CommandDispatcher.html').Status -eq 404) 'internal framework copies return 404'

    Write-Host 'Public URLs, source links and NuGet page'
    foreach ($path in '/', '/index.html', '/api/dotnet/Savvyio.html', '/api/extensions/dotnet/Savvyio.Extensions.html',
        '/packages/', '/packages/index.html', '/toc.json', '/xrefmap.yml',
        '/sitemap.xml', '/images/50x50.png', '/images/favicon.ico') {
        Assert-That ((Get-Page $path).Status -eq 200) "$path returns 200"
    }
    $packages = (Get-Page '/packages/').Body
    Assert-That ($packages.Contains('https://www.nuget.org/packages/Savvyio.Core/')) 'NuGet page links to the package'
    $page = Get-Page '/packages'
    Assert-That ($page.Status -eq 301 -and $page.Location -match '/packages/$') 'NuGet navigation link redirects to /packages/'
    Assert-That ((Get-Page '/toc.json').Body -match '"href":\s*"packages"') 'NuGet page is in the top navigation'
    $api = (Get-Page '/api/dotnet/Savvyio.Commands.CommandDispatcher.html').Body
    Assert-That ($api -match 'href="https://github\.com/codebeltnet/savvyio/blob/[^"]+/src/Savvyio\.Commands/CommandDispatcher\.cs/#L\d+') 'View Source links to the repository'
    Assert-That ((Get-Page '/sitemap.xml').Body.Contains('https://docs.savvyio.net/')) 'sitemap uses the public base URL'

    Write-Host 'Branding, theme and search'
    $index = (Get-Page '/').Body
    Assert-That ($index.Contains('Savvy I/O for .NET')) 'application title'
    Assert-That ($index.Contains('images/50x50.png') -and $index.Contains('images/favicon.ico')) 'logo and favicon'
    Assert-That ($index.Contains('Copyright 2021-2026 Geekle')) 'footer'
    Assert-That ($index.Contains('public/ms-style.css') -and $index.Contains('public/ms-style.js') -and $index.Contains('public/framework-view.js')) 'ms-style theme and framework selector'
    Assert-That ($index.Contains('G-KDPCBM5XNC')) 'analytics tag'
    Assert-That ($index.Contains('https://context7.com/widget.js') -and $index.Contains('/codebeltnet/savvyio')) 'Context7 widget'
    Assert-That ($index -notmatch '<form[^>]*\bsearch\b') 'search stays disabled'

    Write-Host 'Run actions'
    & (Join-Path $PSScriptRoot 'BuildRunActions.ps1') -OutputRoot "$work/run-actions" | Out-Null
    $entries = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'run-actions.manifest.json') -Raw | ConvertFrom-Json).examples
    $linked = @(Get-ChildItem (Join-Path $PSScriptRoot 'api') -Recurse -Filter *.md | Select-String 'data-example-id="([0-9a-f]{24})"' -AllMatches |
        ForEach-Object { $_.Matches.Groups[1].Value } | Sort-Object -Unique)
    Assert-That ((@($entries.id | Sort-Object) -join ',') -ceq ($linked -join ',')) "$($entries.Count) manifest entries match the authored associations"
    $mismatches = @(foreach ($entry in $entries) {
        foreach ($transport in $entry.transports) {
            $expected = [IO.File]::ReadAllText("$work/run-actions/$($entry.id)/$transport.ps1")
            $served = Get-Page "/run-actions/$($entry.id)/$transport.ps1"
            if ($served.Status -ne 200 -or $served.Body -cne $expected) { "$($entry.id)/$transport" }
        }
    })
    Assert-That ($mismatches.Count -eq 0) "served run-action scripts match the manifest $($mismatches -join ', ')"
    Assert-That ((Get-Page '/public/run-actions.js').Status -eq 200) 'run-action toolbar module'

    if (-not $SkipLayout) {
        Write-Host 'Responsive layout (390, 768 and 1280 px)'
        if (-not (docker images --quiet $builder)) { docker pull --quiet $builder }
        $builderId = docker image inspect --format '{{.Id}}' $builder
        $container = docker create $builderId
        try { docker cp "${container}:/opt/docfx/tools/Test-Layout.cs" "$work/Test-Layout.cs" }
        finally { docker rm $container | Out-Null }
        dotnet run --file "$work/Test-Layout.cs" -- "$origin/api/dotnet/Savvyio.html" "$origin/api/dotnet/Savvyio.Commands.CommandDispatcher.html" "$origin/api/extensions/dotnet/Savvyio.Extensions.SavvyioOptionsExtensions.html?view=net-10.0"
        Assert-That ($LASTEXITCODE -eq 0) 'layout fits at every width'
    }
}
finally {
    if ($server) { docker stop $server | Out-Null }
    Pop-Location
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction Ignore
}
if ($failures.Count) { throw "$($failures.Count) documentation check(s) failed: $($failures -join '; ')" }
Write-Host 'All documentation checks passed.'
