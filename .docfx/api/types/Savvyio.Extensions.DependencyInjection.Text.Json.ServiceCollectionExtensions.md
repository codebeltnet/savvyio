---
uid: Savvyio.Extensions.DependencyInjection.Text.Json.ServiceCollectionExtensions
example:
- *content
---
Register `JsonMarshaller` in the DI container with `AddJsonMarshaller`. The example configures camel-case property names and indented output, resolves `IMarshaller`, serializes an order document, and confirms the configured JSON layout.

```csharp
// Program.cs
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json;
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.Text.Json;
using Savvyio;

var services = new ServiceCollection();
services.AddJsonMarshaller(options =>
{
    options.Settings.PropertyNamingPolicy = JsonNamingPolicy.CamelCase;
    options.Settings.WriteIndented = true;
});

using var provider = services.BuildServiceProvider();
var marshaller = provider.GetRequiredService<IMarshaller>();
using var stream = marshaller.Serialize(new OrderDocument { Id = "ORD-42", Customer = "alice" });
using var reader = new StreamReader(stream);
var json = reader.ReadToEnd().Replace("\r\n", "\n").Trim();

Console.WriteLine(Convert.ToString(json, CultureInfo.InvariantCulture));

public sealed class OrderDocument
{
    public string Id { get; set; } = string.Empty;

    public string Customer { get; set; } = string.Empty;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="ec826ed18eea74582fd5d63d"><a href="~/run-actions/ec826ed18eea74582fd5d63d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ec826ed18eea74582fd5d63d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
