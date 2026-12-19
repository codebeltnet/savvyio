---
uid: Savvyio.HandlerFactory
example:
- *content
---
`HandlerFactory.CreateFireForget` builds a fire-and-forget activator from a registry configuration. The example registers a command handler, invokes it synchronously and asynchronously, and prints the handling results.

```csharp
// Program.cs
using System;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Handlers;

var notifications = HandlerFactory.CreateFireForget<IRequest>(registry =>
{
    registry.Register<CreateOrderCommand>(command => Console.WriteLine($"SyncProcessing={command.OrderId}"));
    registry.RegisterAsync<CreateOrderCommand>((command, _) =>
    {
        Console.WriteLine($"AsyncProcessing={command.OrderId}");
        return Task.CompletedTask;
    });
});
var command = new CreateOrderCommand("ORD-42");
var invokedSync = notifications.TryInvoke(command);
var invokedAsync = await notifications.TryInvokeAsync(command);

Console.WriteLine($"InvokedSync={invokedSync}");
Console.WriteLine($"InvokedAsync={invokedAsync.Succeeded}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="80b83edf0b78672621097003"><a href="~/run-actions/80b83edf0b78672621097003/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/80b83edf0b78672621097003/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

