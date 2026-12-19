---
uid: Savvyio.Commands.SavvyioOptionsExtensions
example:
- *content
---
This example shows how to configure SavvyioOptions for a command-only application service. The options register both the command handler implementation and the default command dispatcher so command commits can resolve without manual type bookkeeping.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Commands;
using Savvyio.Handlers;

var options = new SavvyioOptions()
    .AddCommandHandler<CreateOrderHandler>()
    .AddCommandDispatcher();

Console.WriteLine($"HandlerServiceTypes={options.HandlerServiceTypes.Count}");
Console.WriteLine($"HandlerImplementationTypes={options.HandlerImplementationTypes.Count}");
Console.WriteLine($"DispatcherServiceTypes={options.DispatcherServiceTypes.Count}");
Console.WriteLine($"DispatcherImplementationTypes={options.DispatcherImplementationTypes.Count}");

public sealed class CreateOrderHandler : ICommandHandler
{
    public IFireForgetActivator<ICommand> Delegates => HandlerFactory.CreateFireForget<ICommand>(registry => registry.Register<CreateOrderCommand>(_ => { }));
}

public sealed record CreateOrderCommand(string OrderId) : Request, ICommand;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f961fac3e52d8f0bb3aa0c1b"><a href="~/run-actions/f961fac3e52d8f0bb3aa0c1b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f961fac3e52d8f0bb3aa0c1b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
