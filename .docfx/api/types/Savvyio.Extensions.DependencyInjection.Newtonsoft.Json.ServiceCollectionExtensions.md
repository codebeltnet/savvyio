---
uid: Savvyio.Extensions.DependencyInjection.Newtonsoft.Json.ServiceCollectionExtensions
example:
- *content
---
Register `NewtonsoftJsonMarshaller` in the DI container with `AddNewtonsoftJsonMarshaller`.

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
