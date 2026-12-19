---
uid: Savvyio.Extensions.DependencyInjection.Text.Json.ServiceCollectionExtensions
example:
- *content
---
Register `JsonMarshaller` in the DI container with `AddJsonMarshaller`. The example configures camel-case property names and indented output, resolves `IMarshaller`, and serializes an order document to show the configured JSON layout.

```csharp
// Program.cs
using System;
using System.IO;
using System.Text.Json;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.Text.Json;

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

Console.WriteLine(json);

public sealed class OrderDocument
{
    public string Id { get; set; } = string.Empty;

    public string Customer { get; set; } = string.Empty;
}
```
