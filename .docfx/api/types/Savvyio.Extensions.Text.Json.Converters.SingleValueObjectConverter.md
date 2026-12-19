---
uid: Savvyio.Extensions.Text.Json.Converters.SingleValueObjectConverter
example:
- *content
---
`SingleValueObjectConverter` serializes single-value objects as their underlying JSON value instead of a nested object. The example serializes an order number as a plain JSON string and confirms the round-tripped value.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Text.Json;
using System;
using Savvyio.Domain;
using Savvyio.Extensions.Text.Json.Converters;

var options = new JsonSerializerOptions
{
    PropertyNamingPolicy = JsonNamingPolicy.CamelCase
};
options.Converters.Add(new SingleValueObjectConverter());
var orderNumber = new OrderNumber("SO-42");

var json = JsonSerializer.Serialize(orderNumber, options);
var restored = JsonSerializer.Deserialize<OrderNumber>(json, options);

Console.WriteLine(Convert.ToString(json, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(restored!.Value, CultureInfo.InvariantCulture));

public sealed record OrderNumber : SingleValueObject<string>
{
    public OrderNumber(string value) : base(value)
    {
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4df570a55e2ccb0b82ecb507"><a href="~/run-actions/4df570a55e2ccb0b82ecb507/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4df570a55e2ccb0b82ecb507/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
