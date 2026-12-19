---
uid: Savvyio.Extensions.DependencyInjection.Newtonsoft.Json.ServiceCollectionExtensions
example:
- *content
---
Register `NewtonsoftJsonMarshaller` in the DI container with `AddNewtonsoftJsonMarshaller`, configuring Newtonsoft.Json formatting and null-value handling through the options setup callback. The example builds a service provider, resolves the registered `IMarshaller`, serializes an order document with a null note, and prints the formatted JSON to show the configured behavior of the DI registration.

```csharp
// Program.cs
using System;
using System.IO;
using Microsoft.Extensions.DependencyInjection;
using Newtonsoft.Json;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.Newtonsoft.Json;

var services = new ServiceCollection();
services.AddNewtonsoftJsonMarshaller(options =>
{
    options.Settings.Formatting = Formatting.Indented;
    options.Settings.NullValueHandling = NullValueHandling.Ignore;
});

using var provider = services.BuildServiceProvider();
var marshaller = provider.GetRequiredService<IMarshaller>();
using var stream = marshaller.Serialize(new OrderDocument { Id = "ORD-42", Note = null });
using var reader = new StreamReader(stream);
var json = reader.ReadToEnd().Replace("\r\n", "\n").Trim();

Console.WriteLine(json);

public sealed class OrderDocument
{
    public string Id { get; set; } = string.Empty;

    public string Note { get; set; }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2fa6f5ea1f3c20bfeb12b521"><a href="~/run-actions/2fa6f5ea1f3c20bfeb12b521/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2fa6f5ea1f3c20bfeb12b521/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
