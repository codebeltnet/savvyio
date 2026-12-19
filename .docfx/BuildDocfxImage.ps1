#requires -Version 7.3
# Builds the framework-view documentation image with the shared codebeltnet/docfx builder and its
# orchestration script. Generated site, NGINX configuration and logs are written to .bot/docfx (ignored by Git).
[CmdletBinding()]
param([string] $Platform = 'linux/amd64,linux/arm64')
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

$builder = 'codebeltnet/docfx:2'
$tools = $null
Push-Location (Split-Path -Parent $PSScriptRoot)
try {
    $version = minver -i -t v -v w
    & (Join-Path $PSScriptRoot 'BuildRunActions.ps1')
    # Ignored inputs are staged explicitly; Git metadata, tracked and untracked files are staged by the engine.
    $signed = Test-Path -LiteralPath savvyio.snk -PathType Leaf
    $inputs = @('.docfx/run-actions')
    if ($signed) { $inputs += 'savvyio.snk' }

    # Extract and run the same image ID so a floating tag refresh cannot change the builder mid-build.
    docker pull --quiet $builder
    $id = docker image inspect --format '{{.Id}}' $builder
    $tools = [IO.Directory]::CreateTempSubdirectory('savvyio-docfx-tools-').FullName
    $container = docker create $id
    try { docker cp "${container}:/opt/docfx" $tools }
    finally { docker rm $container | Out-Null }

    # Directory.Build.props assigns SkipSignAssembly and gates SignAssembly on CI/author identity, so pass both
    # as explicit MSBuild properties to make metadata generation follow the availability of the signing key.
    & "$tools/docfx/tools/Build-FrameworkViewImage.ps1" -Builder $id -Image "savvyio-docfx:$version" -Platform $Platform `
        -Include $inputs -Properties @{ SignAssembly = "$signed"; SkipSignAssembly = "$(-not $signed)" }
}
finally {
    if ($tools) { Remove-Item -LiteralPath $tools -Recurse -Force -ErrorAction Ignore }
    Remove-Item -LiteralPath (Join-Path $PSScriptRoot 'run-actions') -Recurse -Force -ErrorAction Ignore
    Pop-Location
}
