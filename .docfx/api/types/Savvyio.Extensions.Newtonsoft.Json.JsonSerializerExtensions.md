---
uid: Savvyio.Extensions.Newtonsoft.Json.JsonSerializerExtensions
example:
- *content
---
`ResolvePropertyKeyByConvention` and `ResolveDictionaryKeyByConvention` derive JSON property names and dictionary key names from the serializer's configured naming strategy. The test uses a snake-case naming strategy and asserts both resolved keys for `OrderId`.

```csharp
using Newtonsoft.Json;
using Newtonsoft.Json.Serialization;
using Savvyio.Extensions.Newtonsoft.Json;
using Xunit;

namespace Savvyio.Extensions.Newtonsoft.Json;

public class JsonSerializerExtensionsTest
{
    [Fact]
    public void ResolveKeysByConvention_ShouldUseConfiguredSnakeCaseNamingStrategy()
    {
        var serializer = JsonSerializer.Create(new JsonSerializerSettings
        {
            ContractResolver = new DefaultContractResolver
            {
                NamingStrategy = new SnakeCaseNamingStrategy()
            }
        });

        Assert.Equal("order_id", serializer.ResolvePropertyKeyByConvention("OrderId"));
        Assert.Equal("OrderId", serializer.ResolveDictionaryKeyByConvention("OrderId"));
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="c976938b2fdf354c7f008bb2"><a href="~/run-actions/c976938b2fdf354c7f008bb2/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c976938b2fdf354c7f008bb2/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

