---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.AggregateRootConverter`1
example:
- *content
---
Add `AggregateRootConverter<TKey>` to `JsonSerializerSettings` to round-trip aggregate roots through Newtonsoft.Json. The test serializes an order aggregate, deserializes it with the converter, and asserts the restored identifier and customer.

```csharp
using System;
using Newtonsoft.Json;
using Savvyio.Domain;
using Savvyio.Extensions.Newtonsoft.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Newtonsoft.Json.Converters;

public class AggregateRootConverterTest
{
    [Fact]
    public void AggregateRootConverter_ShouldRoundTripAggregateRoot()
    {
        var settings = new JsonSerializerSettings();
        settings.Converters.Add(new AggregateRootConverter<Guid>());
        var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
        var json = JsonConvert.SerializeObject(new OrderAggregate(id, "CUS-42"), settings);
        var roundTripped = JsonConvert.DeserializeObject<OrderAggregate>(json, settings);

        Assert.NotNull(roundTripped);
        Assert.Equal(id, roundTripped!.Id);
        Assert.Equal("CUS-42", roundTripped.CustomerId);
    }

    public sealed class OrderAggregate : AggregateRoot<Guid>
    {
        public OrderAggregate(Guid id, string customerId) : base(id)
        {
            CustomerId = customerId;
        }

        public string CustomerId { get; }
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="7374951b6adc6611093a754f"><a href="~/run-actions/7374951b6adc6611093a754f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7374951b6adc6611093a754f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
