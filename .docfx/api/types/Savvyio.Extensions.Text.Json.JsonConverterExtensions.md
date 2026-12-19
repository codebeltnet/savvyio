---
uid: Savvyio.Extensions.Text.Json.JsonConverterExtensions
example:
- *content
---
`JsonConverterExtensions` adds the Savvy I/O converters to `JsonSerializerOptions.Converters` through chained calls. The example registers all six converters, round-trips a message with a command payload, and confirms the converter count and restored message.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Text.Json.Serialization;
using System.Text.Json;
using System;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;
using Savvyio;

var options = new JsonSerializerOptions
{
    PropertyNamingPolicy = JsonNamingPolicy.CamelCase
};
options.Converters.RemoveAllOf<JsonConverter>();
options.Converters.RemoveAllOf(typeof(JsonConverter));
options.Converters.AddMetadataDictionaryConverter();
options.Converters.AddMessageConverter();
options.Converters.AddRequestConverter();
options.Converters.AddSingleValueObjectConverter();
options.Converters.AddDateTimeConverter();
options.Converters.AddDateTimeOffsetConverter();
var message = new Message<PlaceOrderCommand>(
    "msg-001",
    new Uri("urn:orders"),
    nameof(PlaceOrderCommand),
    new PlaceOrderCommand("SO-42"),
    new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));

var json = JsonSerializer.Serialize(message, options);
var restored = JsonSerializer.Deserialize<Message<PlaceOrderCommand>>(json, options);

Console.WriteLine(Convert.ToString(options.Converters.Count, CultureInfo.InvariantCulture));
Console.WriteLine(json);
Console.WriteLine(Convert.ToString(restored!.Id, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(restored.Data.OrderId, CultureInfo.InvariantCulture));

public sealed record PlaceOrderCommand(string OrderId) : IRequest;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="3941f0e26e32945f7cc5e2fa"><a href="~/run-actions/3941f0e26e32945f7cc5e2fa/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3941f0e26e32945f7cc5e2fa/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

