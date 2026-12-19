---
uid: Savvyio.Extensions.Text.Json.Converters.RequestConverter
example:
- *content
---
`RequestConverter` serializes and rehydrates `IRequest` implementations without a message envelope. The example serializes a command through the `IRequest` interface, deserializes it back, and confirms the restored order ID and quantity.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Text.Json;
using System;
using Savvyio.Extensions.Text.Json.Converters;
using Savvyio;

var options = new JsonSerializerOptions
{
    PropertyNamingPolicy = JsonNamingPolicy.CamelCase
};
options.Converters.Add(new RequestConverter());
IRequest request = new CreateOrderCommand("SO-42", 2);

var json = JsonSerializer.Serialize(request, options);
var restored = JsonSerializer.Deserialize<CreateOrderCommand>(json, options);

Console.WriteLine(json);
Console.WriteLine(Convert.ToString(restored!.OrderId, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(restored.Quantity, CultureInfo.InvariantCulture));

public sealed record CreateOrderCommand(string OrderId, int Quantity) : IRequest;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="eec614dc6b41db8ac6a49c2d"><a href="~/run-actions/eec614dc6b41db8ac6a49c2d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/eec614dc6b41db8ac6a49c2d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
