---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.ValueObjectConverter
example:
- *content
---
Add `ValueObjectConverter` to `JsonSerializerSettings` to round-trip value objects with multiple properties. The test serializes and deserializes a `Money` value object and asserts the restored currency and amount.

```csharp
using Newtonsoft.Json;
using Savvyio.Domain;
using Savvyio.Extensions.Newtonsoft.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Newtonsoft.Json.Converters;

public class ValueObjectConverterTest
{
    [Fact]
    public void ValueObjectConverter_ShouldRoundTripValueObject()
    {
        var settings = new JsonSerializerSettings();
        settings.Converters.Add(new ValueObjectConverter());
        var json = JsonConvert.SerializeObject(new Money("USD", 12m), settings);
        var roundTripped = JsonConvert.DeserializeObject<Money>(json, settings);

        Assert.NotNull(roundTripped);
        Assert.Equal("USD", roundTripped!.Currency);
        Assert.Equal(12m, roundTripped.Amount);
    }

    public sealed record Money : ValueObject
    {
        public Money(string currency, decimal amount)
        {
            Currency = currency;
            Amount = amount;
        }

        public string Currency { get; }

        public decimal Amount { get; }
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="7084a757093641ce54557d82"><a href="~/run-actions/7084a757093641ce54557d82/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7084a757093641ce54557d82/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
