---
uid: Savvyio.Extensions.Text.Json.Converters.RequestConverter
example:
- *content
---
`RequestConverter` serializes and rehydrates `IRequest` implementations without a message envelope. The test serializes a command through the `IRequest` interface, deserializes it back, and asserts the restored order ID and quantity.

```csharp
using System.Text.Json;
using Savvyio;
using Savvyio.Extensions.Text.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Text.Json.Converters;

public class RequestConverterTest
{
    [Fact]
    public void RequestConverter_ShouldRoundTripCommandThroughRequestInterface()
    {
        var options = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase
        };
        options.Converters.Add(new RequestConverter());
        IRequest request = new CreateOrderCommand("SO-42", 2);

        var json = JsonSerializer.Serialize(request, options);
        var restored = JsonSerializer.Deserialize<CreateOrderCommand>(json, options);

        Assert.Contains("\"orderId\":\"SO-42\"", json);
        Assert.NotNull(restored);
        Assert.Equal("SO-42", restored!.OrderId);
        Assert.Equal(2, restored.Quantity);
    }

    public sealed record CreateOrderCommand(string OrderId, int Quantity) : IRequest;
}
```
