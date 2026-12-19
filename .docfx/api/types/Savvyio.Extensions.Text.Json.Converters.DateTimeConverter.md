---
uid: Savvyio.Extensions.Text.Json.Converters.DateTimeConverter
example:
- *content
---
`DateTimeConverter` serializes `DateTime` values in round-trip ISO8601 format. The example registers the converter, serializes a scheduling window, and confirms the ISO8601 payload and restored timestamp.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Text.Json;
using System;
using Savvyio.Extensions.Text.Json.Converters;

var options = new JsonSerializerOptions
{
    PropertyNamingPolicy = JsonNamingPolicy.CamelCase
};
options.Converters.Add(new DateTimeConverter());
var window = new SchedulingWindow(new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));

var json = JsonSerializer.Serialize(window, options);
var restored = JsonSerializer.Deserialize<SchedulingWindow>(json, options);

Console.WriteLine(json);
Console.WriteLine(Convert.ToString(restored!.StartsAt, CultureInfo.InvariantCulture));

public sealed record SchedulingWindow(DateTime StartsAt);
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="19a8ea30925e0721e2ffd770"><a href="~/run-actions/19a8ea30925e0721e2ffd770/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/19a8ea30925e0721e2ffd770/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
