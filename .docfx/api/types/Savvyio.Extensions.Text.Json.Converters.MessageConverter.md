---
uid: Savvyio.Extensions.Text.Json.Converters.MessageConverter
example:
- *content
---
`MessageConverter` serializes and deserializes `IMessage<T>` envelopes with their source, type, timestamp, and typed payload. The test round-trips a message carrying a ship-order command and asserts the envelope ID and command order ID.

```csharp
using System;
using System.Text.Json;
using Savvyio;
using Savvyio.Extensions.Text.Json.Converters;
using Savvyio.Messaging;
using Xunit;

namespace Savvyio.Extensions.Text.Json.Converters;

public class MessageConverterTest
{
    [Fact]
    public void MessageConverter_ShouldRoundTripMessageEnvelope()
    {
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

        Assert.Contains("\"msg-001\"", json);
        Assert.Contains("SO-42", json);
        Assert.NotNull(restored);
        Assert.Equal("msg-001", restored!.Id);
        Assert.Equal("SO-42", restored.Data.OrderId);
    }

    public sealed record ShipOrderCommand(string OrderId) : IRequest;
}
```
