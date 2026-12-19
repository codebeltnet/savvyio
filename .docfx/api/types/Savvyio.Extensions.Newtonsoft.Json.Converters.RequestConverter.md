---
uid: Savvyio.Extensions.Newtonsoft.Json.Converters.RequestConverter
example:
- *content
---
Add `RequestConverter` to `JsonSerializerSettings` to rehydrate request types with read-only properties. The test serializes and deserializes a `CreateOrderCommand` and asserts the restored order ID and quantity.

```csharp
using Newtonsoft.Json;
using Savvyio;
using Savvyio.Extensions.Newtonsoft.Json;
using Savvyio.Extensions.Newtonsoft.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Newtonsoft.Json.Converters;

public class RequestConverterTest
{
    [Fact]
    public void RequestConverter_ShouldRehydrateRequestWithReadOnlyProperties()
    {
        var settings = new JsonSerializerSettings();
        settings.Converters.AddMetadataDictionaryConverter();
        settings.Converters.Add(new RequestConverter());
        var json = JsonConvert.SerializeObject(new CreateOrderCommand("SO-42", 2), settings);
        var roundTripped = JsonConvert.DeserializeObject<CreateOrderCommand>(json, settings);

        Assert.NotNull(roundTripped);
        Assert.Equal("SO-42", roundTripped!.OrderId);
        Assert.Equal(2, roundTripped.Quantity);
    }

    public sealed record CreateOrderCommand(string OrderId, int Quantity) : Request;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="7c27ae070876d27e467e0f43"><a href="~/run-actions/7c27ae070876d27e467e0f43/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7c27ae070876d27e467e0f43/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
