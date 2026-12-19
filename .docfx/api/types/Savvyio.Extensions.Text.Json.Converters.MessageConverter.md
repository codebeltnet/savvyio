---
uid: Savvyio.Extensions.Text.Json.Converters.MessageConverter
example:
- *content
---
`MessageConverter` serializes and deserializes `IMessage<T>` envelopes with their source, type, timestamp, and typed payload. The example round-trips a message carrying a ship-order command and confirms the envelope ID and command order ID.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Text.Json;
using System;
using Savvyio.Extensions.Text.Json.Converters;
using Savvyio.Messaging;
using Savvyio;

var options = new JsonSerializerOptions
{
    PropertyNamingPolicy = JsonNamingPolicy.CamelCase
};
options.Converters.Add(new MessageConverter());
var message = new Message<ShipOrderCommand>(
    "msg-001",
    new Uri("urn:orders"),
    nameof(ShipOrderCommand),
    new ShipOrderCommand("SO-42"),
    new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));

var json = JsonSerializer.Serialize(message, options);
var restored = JsonSerializer.Deserialize<Message<ShipOrderCommand>>(json, options);

Console.WriteLine(json);
Console.WriteLine(json);
Console.WriteLine(Convert.ToString(restored!.Id, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(restored.Data.OrderId, CultureInfo.InvariantCulture));

public sealed record ShipOrderCommand(string OrderId) : IRequest;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f5ac19247023948c1b32b451"><a href="~/run-actions/f5ac19247023948c1b32b451/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f5ac19247023948c1b32b451/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
