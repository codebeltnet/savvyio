---
uid: Savvyio.Commands.CommandDispatcher
example:
- *content
---
This example shows how to wire the built-in command dispatcher to a concrete command handler through ServiceLocator. The setup mirrors a mediator pipeline where the handler tracks processed order identifiers and the dispatcher invokes it with a fire-and-forget command.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using Savvyio;
using Savvyio.Commands;
using Savvyio.Dispatchers;
using Savvyio.Handlers;

var handler = new CreateOrderHandler();
var dispatcher = new CommandDispatcher(new ServiceLocator(serviceType => serviceType == typeof(ICommandHandler) ? new[] { handler } : []));
dispatcher.Commit(new CreateOrderCommand("ORD-42"));

Console.WriteLine($"ProcessedOrders={string.Join(",", handler.ProcessedOrders)}");

public sealed class CreateOrderHandler : ICommandHandler
{
    public List<string> ProcessedOrders { get; } = new();
    public IFireForgetActivator<ICommand> Delegates => HandlerFactory.CreateFireForget<ICommand>(registry => registry.Register<CreateOrderCommand>(command => ProcessedOrders.Add(command.OrderId)));
}

public sealed record CreateOrderCommand(string OrderId) : Request, ICommand;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="9abd260834af782c4a002592"><a href="~/run-actions/9abd260834af782c4a002592/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/9abd260834af782c4a002592/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
