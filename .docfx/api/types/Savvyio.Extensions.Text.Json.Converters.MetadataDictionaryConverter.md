---
uid: Savvyio.Extensions.Text.Json.Converters.MetadataDictionaryConverter
example:
- *content
---
`MetadataDictionaryConverter` serializes and deserializes `IMetadataDictionary` values used across commands and events. The example round-trips tenant and attempt metadata and confirms the restored values.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Text.Json;
using System;
using Savvyio.Extensions.Text.Json.Converters;
using Savvyio;

var options = new JsonSerializerOptions
{
    PropertyNamingPolicy = JsonNamingPolicy.CamelCase
};
options.Converters.Add(new MetadataDictionaryConverter());
IMetadataDictionary metadata = new MetadataDictionary
{
    ["tenant"] = "northwind",
    ["attempts"] = 3L
};

var json = JsonSerializer.Serialize(metadata, options);
var restored = JsonSerializer.Deserialize<IMetadataDictionary>(json, options);

Console.WriteLine(json);
Console.WriteLine(Convert.ToString(restored!["tenant"], CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(restored["attempts"], CultureInfo.InvariantCulture));
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="9b3c24b8b228f35f3bb7c58d"><a href="~/run-actions/9b3c24b8b228f35f3bb7c58d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/9b3c24b8b228f35f3bb7c58d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
