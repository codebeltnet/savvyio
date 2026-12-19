---
uid: Savvyio.Extensions.Text.Json.Converters.SingleValueObjectConverter
example:
- *content
---
`SingleValueObjectConverter` serializes single-value objects as their underlying JSON value instead of a nested object. The test serializes an order number as a plain JSON string and asserts the round-tripped value.

```csharp
using System.Text.Json;
using Savvyio.Domain;
using Savvyio.Extensions.Text.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Text.Json.Converters;

public class SingleValueObjectConverterTest
{
    [Fact]
    public void SingleValueObjectConverter_ShouldSerializeUnderlyingValue()
    {
        var options = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase
        };
        options.Converters.Add(new SingleValueObjectConverter());
        var orderNumber = new OrderNumber("SO-42");

        var json = JsonSerializer.Serialize(orderNumber, options);
        var restored = JsonSerializer.Deserialize<OrderNumber>(json, options);

        Assert.Equal("\"SO-42\"", json);
        Assert.NotNull(restored);
        Assert.Equal("SO-42", restored!.Value);
    }

    public sealed record OrderNumber : SingleValueObject<string>
    {
        public OrderNumber(string value) : base(value)
        {
        }
    }
}
```
