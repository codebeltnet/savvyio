---
uid: Savvyio.Extensions.DependencyInjection.ServiceCollectionExtensions
example:
- *content
---
Register Savvy I/O in the DI container with `AddSavvyIO`, add the handler descriptor, a service locator, a data source, and a marshaller — all through `IServiceCollection` extension methods. The example registers the services and resolves each one from the built provider.

```csharp
// Program.cs
using System;
using System.IO;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Dispatchers;
using Savvyio.Extensions.DependencyInjection;

var services = new ServiceCollection();
services.AddSavvyIO(options => options.EnableHandlerServicesDescriptor());
services.AddHandlerServicesDescriptor();
services.AddServiceLocator();
services.AddDataSource<AppDataSource>();
services.AddMarshaller<AppMarshaller>(provider => new AppMarshaller());

using var provider = services.BuildServiceProvider();
var locator = provider.GetRequiredService<IServiceLocator>();
var dataSource = provider.GetRequiredService<Savvyio.IDataSource>();
var marshaller = provider.GetRequiredService<IMarshaller>();
var descriptor = provider.GetRequiredService<Savvyio.IHandlerServicesDescriptor>();

Console.WriteLine($"ServiceLocator={locator is not null}");
Console.WriteLine($"DataSource={dataSource is not null}");
Console.WriteLine($"Marshaller={marshaller is not null}");
Console.WriteLine($"HandlerDescriptor={descriptor is not null}");

public sealed class AppDataSource : Savvyio.IDataSource { }

public sealed class AppMarshaller : IMarshaller
{
    public Stream Serialize<TValue>(TValue value) => Stream.Null;
    public Stream Serialize(object value, Type inputType) => Stream.Null;
    public TValue Deserialize<TValue>(Stream data) => default!;
    public object Deserialize(Stream data, Type returnType) => null!;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="9e5a78077f9e929a17bb8b9b"><a href="~/run-actions/9e5a78077f9e929a17bb8b9b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/9e5a78077f9e929a17bb8b9b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


