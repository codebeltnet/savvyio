---
uid: Savvyio.Extensions.Text.Json.JsonSerializerOptionsExtensions
example:
- *content
---
`Clone` copies `JsonSerializerOptions` and applies additional settings to the copy. The example clones camel-case options with indentation enabled, serializes an order document, and confirms the clone and source remain independent.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Text.Json;
using System;
using Savvyio.Extensions.Text.Json.Converters;
using Savvyio.Extensions.Text.Json;

var options = new JsonSerializerOptions
{
    PropertyNamingPolicy = JsonNamingPolicy.CamelCase
};
options.Converters.Add(new DateTimeConverter());

var clone = options.Clone(copy => copy.WriteIndented = true);
var json = JsonSerializer.Serialize(new OrderDocument("ORD-42"), clone);

Console.WriteLine(!ReferenceEquals(options, clone));
Console.WriteLine(clone.PropertyNamingPolicy == JsonNamingPolicy.CamelCase);
Console.WriteLine(clone.WriteIndented);
Console.WriteLine(!(options.WriteIndented));
Console.WriteLine("Count=" + clone.Converters.Count());
Console.WriteLine("Count=" + options.Converters.Count());
Console.WriteLine(json);
Console.WriteLine(json);

public sealed record OrderDocument(string Id);
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="68db6948630f33ebb958d7ef"><a href="~/run-actions/68db6948630f33ebb958d7ef/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/68db6948630f33ebb958d7ef/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
