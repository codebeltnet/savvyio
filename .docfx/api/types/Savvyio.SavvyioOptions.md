---
uid: Savvyio.SavvyioOptions
example:
- *content
---
`SavvyioOptions` registers handlers and dispatchers and enables discovery and descriptor features. The example configures each option, then prints the handler and dispatcher counts and discovery flags.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Dispatchers;
using Savvyio.Handlers;

var options = new SavvyioOptions()
    .EnableHandlerDiscovery()
    .EnableDispatcherDiscovery()
    .EnableHandlerServicesDescriptor()
    .AddHandler<IFireForgetHandler<IRequest>, IRequest, CreateOrderHandler>()
    .AddDispatcher<IDispatcher, RecordingDispatcher>();

Console.WriteLine($"Handlers={options.HandlerImplementationTypes.Count}");
Console.WriteLine($"Dispatchers={options.DispatcherImplementationTypes.Count}");
Console.WriteLine($"HandlerDiscovery={options.AllowHandlerDiscovery}");
Console.WriteLine($"DispatcherDiscovery={options.AllowDispatcherDiscovery}");
Console.WriteLine($"Descriptor={options.IncludeHandlerServicesDescriptor}");

public sealed class RecordingDispatcher : IDispatcher
{
}

public sealed class CreateOrderHandler : IFireForgetHandler<IRequest>
{
    public IFireForgetActivator<IRequest> Delegates =>
        HandlerFactory.CreateFireForget<IRequest>(registry => registry.Register<CreateOrderCommand>(_ => { }));
}

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="e5a787320b876e9944455e42"><a href="~/run-actions/e5a787320b876e9944455e42/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/e5a787320b876e9944455e42/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


