---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.AggregateRootConverter`1
example:
- *content
---
Add `AggregateRootConverter<TKey>` to `JsonSerializerSettings` to round-trip aggregate roots through Newtonsoft.Json. The example serializes an order aggregate, deserializes it with the converter, and confirms the restored identifier and customer.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System;
using Newtonsoft.Json;
using Savvyio.Domain;
using Savvyio.Extensions.Newtonsoft.Json.Converters;

var settings = new JsonSerializerSettings();
settings.Converters.Add(new AggregateRootConverter<Guid>());
var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
var json = JsonConvert.SerializeObject(new OrderAggregate(id, "CUS-42"), settings);
var roundTripped = JsonConvert.DeserializeObject<OrderAggregate>(json, settings);

Console.WriteLine(Convert.ToString(roundTripped!.Id, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(roundTripped.CustomerId, CultureInfo.InvariantCulture));

public sealed class OrderAggregate : AggregateRoot<Guid>
{
    public OrderAggregate(Guid id, string customerId) : base(id)
    {
        CustomerId = customerId;
    }

    public string CustomerId { get; }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="7374951b6adc6611093a754f"><a href="~/run-actions/7374951b6adc6611093a754f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7374951b6adc6611093a754f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
