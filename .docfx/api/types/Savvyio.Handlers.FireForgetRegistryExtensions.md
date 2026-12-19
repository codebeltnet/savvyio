---
uid: Savvyio.Handlers.FireForgetRegistryExtensions
example:
- *content
---
`RegisterAsync` adapts a task-returning handler to the cancellation-aware registry overload. The example registers a handler on a recording registry, invokes it, and asserts the handled order ID through output.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Handlers;

var registry = new RecordingRegistry();
var handled = new List<string>();
registry.RegisterAsync<CreateOrderCommand>(command =>
{
    handled.Add(command.OrderId);
    return Task.CompletedTask;
});
await registry.InvokeAsync(new CreateOrderCommand("ORD-42"));

Console.WriteLine($"Handled={handled.Single()}");

public sealed record CreateOrderCommand(string OrderId) : Request;

public sealed class RecordingRegistry : IFireForgetRegistry<IRequest>
{
    private Func<CreateOrderCommand, CancellationToken, Task> _handler;

    public void Register<T>(Action<T> handler) where T : class, IRequest
    {
    }

    public void RegisterAsync<T>(Func<T, CancellationToken, Task> handler) where T : class, IRequest
    {
        if (typeof(T) == typeof(CreateOrderCommand))
        {
            _handler = (Func<CreateOrderCommand, CancellationToken, Task>)(object)handler;
        }
    }

    public Task InvokeAsync(CreateOrderCommand command)
    {
        return _handler?.Invoke(command, CancellationToken.None) ?? Task.CompletedTask;
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="5df3ea00cb78bb9ff97dea1a"><a href="~/run-actions/5df3ea00cb78bb9ff97dea1a/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/5df3ea00cb78bb9ff97dea1a/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

