---
uid: Savvyio.Extensions.Text.Json.JsonConverterExtensions
example:
- *content
---
`JsonConverterExtensions` adds the Savvy I/O converters to `JsonSerializerOptions.Converters` through chained calls. The test registers all six converters, round-trips a message with a command payload, and asserts the converter count and restored message.

```csharp
using System;
using System.Text.Json;
using System.Text.Json.Serialization;
using Savvyio;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;
using Xunit;

namespace Savvyio.Extensions.Text.Json;

public class JsonConverterExtensionsTest
{
    [Fact]
    public void AddConverters_ShouldRegisterAllSavvyioConvertersForMessageRoundTrip()
    {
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

        Assert.Equal(6, options.Converters.Count);
        Assert.Contains("SO-42", json);
        Assert.NotNull(restored);
        Assert.Equal("msg-001", restored!.Id);
        Assert.Equal("SO-42", restored.Data.OrderId);
    }

    public sealed record PlaceOrderCommand(string OrderId) : IRequest;
}
```

