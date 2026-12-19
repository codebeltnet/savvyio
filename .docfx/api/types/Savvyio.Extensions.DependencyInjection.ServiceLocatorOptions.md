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

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="3e6e61d13c0d08f9351da13f"><a href="~/run-actions/3e6e61d13c0d08f9351da13f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3e6e61d13c0d08f9351da13f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

