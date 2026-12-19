---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.SingleValueObjectConverter
example:
- *content
---
Add `SingleValueObjectConverter` to `JsonSerializerSettings` to serialize a single-value object as its wrapped value. The example round-trips an `OrderNumber` and confirms both the JSON value and the restored contained value.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System;
using Newtonsoft.Json;
using Savvyio.Domain;
using Savvyio.Extensions.Newtonsoft.Json.Converters;

var settings = new JsonSerializerSettings();
settings.Converters.Add(new SingleValueObjectConverter());
var orderNumber = new OrderNumber("SO-42");
var json = JsonConvert.SerializeObject(orderNumber, settings);
var roundTripped = JsonConvert.DeserializeObject<OrderNumber>(json, settings);

Console.WriteLine(Convert.ToString(json, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(roundTripped!.Value, CultureInfo.InvariantCulture));

public sealed record OrderNumber : SingleValueObject<string>
{
    public OrderNumber(string value) : base(value)
    {
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="777358aff8bee5fa239d89ee"><a href="~/run-actions/777358aff8bee5fa239d89ee/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/777358aff8bee5fa239d89ee/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
