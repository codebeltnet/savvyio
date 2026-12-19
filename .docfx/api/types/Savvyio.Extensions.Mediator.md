---
uid: Savvyio.Extensions.Mediator
example:
- *content
---
`Mediator` routes commands, queries, domain events, and integration events through one entry point backed by a `ServiceLocator`. The example registers a command handler, commits a `CreateOrderCommand`, and prints the handled order IDs.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using Savvyio;
using Savvyio.Commands;
using Savvyio.Dispatchers;
using Savvyio.Extensions;
using Savvyio.Handlers;

var handler = new CreateOrderHandler();
var locator = new ServiceLocator(serviceType =>
    serviceType == typeof(ICommandHandler) ? new ICommandHandler[] { handler } : Array.Empty<object>());
var mediator = new Mediator(locator);
mediator.Commit(new CreateOrderCommand("SO-42"));

Console.WriteLine($"ProcessedOrders={handler.ProcessedOrders.Count}");
Console.WriteLine($"LastOrder={handler.ProcessedOrders[0]}");

public sealed class CreateOrderHandler : ICommandHandler
{
    public List<string> ProcessedOrders { get; } = new();

    public IFireForgetActivator<ICommand> Delegates =>
        HandlerFactory.CreateFireForget<ICommand>(r =>
            r.Register<CreateOrderCommand>(cmd => ProcessedOrders.Add(cmd.OrderId)));
}

public sealed record CreateOrderCommand(string OrderId) : Request, ICommand;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="eafd30bd9ad30384ce157968"><a href="~/run-actions/eafd30bd9ad30384ce157968/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/eafd30bd9ad30384ce157968/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

