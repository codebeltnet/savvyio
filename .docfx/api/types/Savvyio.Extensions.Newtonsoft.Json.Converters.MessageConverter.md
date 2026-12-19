---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.MessageConverter
example:
- *content
---
Add `MessageConverter` to `JsonSerializerSettings` to serialize and deserialize Savvy I/O message envelopes. The example round-trips a message carrying a `ShipOrderCommand` and confirms the envelope ID, type, and payload order ID.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System;
using Newtonsoft.Json;
using Savvyio.Extensions.Newtonsoft.Json.Converters;
using Savvyio.Extensions.Newtonsoft.Json;
using Savvyio.Messaging;
using Savvyio;

var settings = new JsonSerializerSettings();
settings.Converters.AddMetadataDictionaryConverter();
settings.Converters.AddMessageConverter();
settings.Converters.AddRequestConverter();
var message = new Message<ShipOrderCommand>(
    "msg-001",
    new Uri("urn:orders"),
    nameof(ShipOrderCommand),
    new ShipOrderCommand("SO-42"),
    new DateTime(2026, 1, 2, 3, 4, 5, DateTimeKind.Utc));
var json = JsonConvert.SerializeObject(message, settings);
var roundTripped = JsonConvert.DeserializeObject<Message<ShipOrderCommand>>(json, settings);

Console.WriteLine(Convert.ToString(roundTripped!.Id, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(roundTripped.Type, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(roundTripped.Data.OrderId, CultureInfo.InvariantCulture));

public sealed record ShipOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="27d63ead87fdead570bb1970"><a href="~/run-actions/27d63ead87fdead570bb1970/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/27d63ead87fdead570bb1970/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
