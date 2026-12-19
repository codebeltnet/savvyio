---
uid: Savvyio.Extensions.DependencyInjection.ServiceLocatorOptions
example:
- *content
---
Configure a `ServiceLocatorOptions` instance to provide a custom `IServiceLocator` factory, passed to `AddServiceLocator`. The example registers a singleton service locator backed by the provider and resolves a registered order service through the created locator.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Dispatchers;
using Savvyio.Extensions.DependencyInjection;

var services = new ServiceCollection();
services.AddSingleton(new OrderService("ORD-42"));
services.AddServiceLocator(options =>
{
    options.Lifetime = ServiceLifetime.Singleton;
    options.ImplementationFactory = provider => new ServiceLocator(type => provider.GetServices(type));
});

using var provider = services.BuildServiceProvider();
var first = provider.GetRequiredService<IServiceLocator>();
var second = provider.GetRequiredService<IServiceLocator>();
object resolved = null;
foreach (var service in first.GetServices(typeof(OrderService)))
{
    resolved = service;
}

Console.WriteLine($"Singleton={ReferenceEquals(first, second)}");
Console.WriteLine($"ResolvedOrder={((OrderService)resolved)?.OrderId}");

public sealed record OrderService(string OrderId);
```

