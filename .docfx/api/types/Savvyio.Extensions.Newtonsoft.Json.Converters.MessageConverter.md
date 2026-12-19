---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.MessageConverter
example:
- *content
---
Add `MessageConverter` to `JsonSerializerSettings` to serialize and deserialize Savvy I/O message envelopes. The test round-trips a message carrying a `ShipOrderCommand` and asserts the envelope ID, type, and payload order ID.

```csharp
using System;
using Newtonsoft.Json;
using Savvyio;
using Savvyio.Extensions.Newtonsoft.Json;
using Savvyio.Extensions.Newtonsoft.Json.Converters;
using Savvyio.Messaging;
using Xunit;

namespace Savvyio.Extensions.Newtonsoft.Json.Converters;

public class MessageConverterTest
{
    [Fact]
    public void MessageConverter_ShouldRoundTripMessageEnvelope()
    {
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

        Assert.NotNull(roundTripped);
        Assert.Equal("msg-001", roundTripped!.Id);
        Assert.Equal(nameof(ShipOrderCommand), roundTripped.Type);
        Assert.Equal("SO-42", roundTripped.Data.OrderId);
    }

    public sealed record ShipOrderCommand(string OrderId) : Request;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="27d63ead87fdead570bb1970"><a href="~/run-actions/27d63ead87fdead570bb1970/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/27d63ead87fdead570bb1970/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
