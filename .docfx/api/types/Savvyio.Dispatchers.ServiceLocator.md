---
uid: Savvyio.Dispatchers.ServiceLocator
example:
- *content
---
This example shows how to adapt an application service collection to Savvy I/O with a lightweight service locator.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using Savvyio.Dispatchers;

var services = new Dictionary<Type, object>
{
    [typeof(ICheckoutDispatcher)] = new CheckoutDispatcher()
};

var locator = new ServiceLocator(serviceType =>
    services.TryGetValue(serviceType, out var service)
        ? new[] { service }
        : Array.Empty<object>());

Console.WriteLine($"Resolved={locator.GetServices(typeof(ICheckoutDispatcher)).Single() is CheckoutDispatcher}");
Console.WriteLine($"UnknownCount={locator.GetServices(typeof(IDisposable)).Count()}");

public interface ICheckoutDispatcher
{
}

public sealed class CheckoutDispatcher : ICheckoutDispatcher
{
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2b138e4fda310101264806dc"><a href="~/run-actions/2b138e4fda310101264806dc/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2b138e4fda310101264806dc/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
