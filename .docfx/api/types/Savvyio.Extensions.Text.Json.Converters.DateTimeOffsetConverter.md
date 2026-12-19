---
uid: Savvyio.Extensions.Text.Json.Converters.DateTimeOffsetConverter
example:
- *content
---
`DateTimeOffsetConverter` writes and reads offset-aware timestamps in round-trip ISO8601 format. The example uses the converter to write a timestamp with a two-hour offset and read it back, confirming the payload and restored value.

```csharp
// Program.cs
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Text;
using System;
using Savvyio.Extensions.Text.Json.Converters;

var converter = new DateTimeOffsetConverter();
var options = new JsonSerializerOptions();
var scheduledAt = new DateTimeOffset(2026, 3, 15, 9, 30, 0, TimeSpan.FromHours(2));
using var stream = new MemoryStream();
using (var writer = new Utf8JsonWriter(stream))
{
    converter.Write(writer, scheduledAt, options);
}
var json = Encoding.UTF8.GetString(stream.ToArray());
var reader = new Utf8JsonReader(stream.ToArray());
reader.Read();

var restored = converter.Read(ref reader, typeof(DateTimeOffset), options);
using var document = JsonDocument.Parse(json);

Console.WriteLine(Convert.ToString(document.RootElement.GetString(), CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(restored, CultureInfo.InvariantCulture));
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="ffa0f49fee9b946ac2d12827"><a href="~/run-actions/ffa0f49fee9b946ac2d12827/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ffa0f49fee9b946ac2d12827/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
