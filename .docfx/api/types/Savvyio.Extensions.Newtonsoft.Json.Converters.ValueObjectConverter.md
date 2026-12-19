---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.ValueObjectConverter
example:
- *content
---
Add `ValueObjectConverter` to `JsonSerializerSettings` to round-trip value objects with multiple properties. The example serializes and deserializes a `Money` value object and confirms the restored currency and amount.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System;
using Newtonsoft.Json;
using Savvyio.Domain;
using Savvyio.Extensions.Newtonsoft.Json.Converters;

var settings = new JsonSerializerSettings();
settings.Converters.Add(new ValueObjectConverter());
var json = JsonConvert.SerializeObject(new Money("USD", 12m), settings);
var roundTripped = JsonConvert.DeserializeObject<Money>(json, settings);

Console.WriteLine(Convert.ToString(roundTripped!.Currency, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(roundTripped.Amount, CultureInfo.InvariantCulture));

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
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="7084a757093641ce54557d82"><a href="~/run-actions/7084a757093641ce54557d82/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7084a757093641ce54557d82/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
