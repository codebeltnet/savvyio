---
uid: Savvyio.Extensions.Newtonsoft.Json.JsonSerializerExtensions
example:
- *content
---
`ResolvePropertyKeyByConvention` and `ResolveDictionaryKeyByConvention` derive JSON property names and dictionary key names from the serializer's configured naming strategy. The example uses a snake-case naming strategy and confirms both resolved keys for `OrderId`.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System;
using Newtonsoft.Json.Serialization;
using Newtonsoft.Json;
using Savvyio.Extensions.Newtonsoft.Json;

var serializer = JsonSerializer.Create(new JsonSerializerSettings
{
    ContractResolver = new DefaultContractResolver
    {
        NamingStrategy = new SnakeCaseNamingStrategy()
    }
});

Console.WriteLine(Convert.ToString(serializer.ResolvePropertyKeyByConvention("OrderId"), CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(serializer.ResolveDictionaryKeyByConvention("OrderId"), CultureInfo.InvariantCulture));
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2526ef605726fe949c8c3129"><a href="~/run-actions/2526ef605726fe949c8c3129/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2526ef605726fe949c8c3129/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

