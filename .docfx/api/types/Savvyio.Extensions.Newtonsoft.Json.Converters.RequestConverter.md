---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.RequestConverter
example:
- *content
---
Add `RequestConverter` to `JsonSerializerSettings` to rehydrate request types with read-only properties. The example serializes and deserializes a `CreateOrderCommand` and confirms the restored order ID and quantity.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System;
using Newtonsoft.Json;
using Savvyio.Extensions.Newtonsoft.Json.Converters;
using Savvyio.Extensions.Newtonsoft.Json;
using Savvyio;

var settings = new JsonSerializerSettings();
settings.Converters.AddMetadataDictionaryConverter();
settings.Converters.Add(new RequestConverter());
var json = JsonConvert.SerializeObject(new CreateOrderCommand("SO-42", 2), settings);
var roundTripped = JsonConvert.DeserializeObject<CreateOrderCommand>(json, settings);

Console.WriteLine(Convert.ToString(roundTripped!.OrderId, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(roundTripped.Quantity, CultureInfo.InvariantCulture));

public sealed record CreateOrderCommand(string OrderId, int Quantity) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f7b84e9a3f5368ac2ce604b0"><a href="~/run-actions/f7b84e9a3f5368ac2ce604b0/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f7b84e9a3f5368ac2ce604b0/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
