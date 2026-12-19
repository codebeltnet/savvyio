---
uid: Savvyio.Extensions.DependencyInjection.SavvyioDependencyInjectionOptions
example:
- *content
---
Configure a `SavvyioDependencyInjectionOptions` instance to control assembly scanning, handler and dispatcher discovery, and DI service lifetimes. The example sets each discovery flag, lifetime, and scan assembly, then prints the resulting option values.

```csharp
// Program.cs
using System;
using System.Linq;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Extensions.DependencyInjection;

var options = new SavvyioDependencyInjectionOptions();
options.AddAssemblyRangeToScan(typeof(SavvyioOptions).Assembly);
options.EnableDispatcherDiscovery();
options.EnableHandlerDiscovery();
options.EnableHandlerServicesDescriptor();
options.ServiceLocatorLifetime = ServiceLifetime.Singleton;
options.HandlerServicesLifetime = ServiceLifetime.Scoped;
options.DispatcherServicesLifetime = ServiceLifetime.Singleton;

Console.WriteLine($"AssembliesToScan={options.AssembliesToScan.Count()}");
Console.WriteLine($"AllowDispatcherDiscovery={options.AllowDispatcherDiscovery}");
Console.WriteLine($"AllowHandlerDiscovery={options.AllowHandlerDiscovery}");
Console.WriteLine($"IncludeHandlerServicesDescriptor={options.IncludeHandlerServicesDescriptor}");
Console.WriteLine($"ServiceLocatorLifetime={options.ServiceLocatorLifetime}");
Console.WriteLine($"HandlerServicesLifetime={options.HandlerServicesLifetime}");
Console.WriteLine($"DispatcherServicesLifetime={options.DispatcherServicesLifetime}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="24c55c82f6d00faca3fc0407"><a href="~/run-actions/24c55c82f6d00faca3fc0407/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/24c55c82f6d00faca3fc0407/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

