---
uid: Savvyio.SavvyioOptionsExtensions
example:
- *content
---
`AddHandlers` and `AddDispatchers` scan assemblies for handler and dispatcher implementations and contracts. The example registers types from its own assembly and prints whether the sample handler, contract, dispatcher, and dispatcher contract were discovered.

```csharp
// Program.cs
using System;
using System.Linq;
using Savvyio;
using Savvyio.Dispatchers;
using Savvyio.Handlers;

var options = new SavvyioOptions()
    .AddHandlers(typeof(CreateOrderHandler).Assembly)
    .AddDispatchers(typeof(CheckoutDispatcher).Assembly);

Console.WriteLine($"HandlerRegistered={options.HandlerImplementationTypes.Contains(typeof(CreateOrderHandler))}");
Console.WriteLine($"HandlerContract={options.HandlerServiceTypes.Contains(typeof(IOrderHandler))}");
Console.WriteLine($"DispatcherRegistered={options.DispatcherImplementationTypes.Contains(typeof(CheckoutDispatcher))}");
Console.WriteLine($"DispatcherContract={options.DispatcherServiceTypes.Contains(typeof(ICheckoutDispatcher))}");

public interface IOrderHandler : IFireForgetHandler<IRequest>
{
}

public sealed class CreateOrderHandler : IOrderHandler
{
    public IFireForgetActivator<IRequest> Delegates =>
        HandlerFactory.CreateFireForget<IRequest>(registry => registry.Register<CreateOrderCommand>(_ => { }));
}

public sealed record CreateOrderCommand(string OrderId) : Request;

public interface ICheckoutDispatcher : IDispatcher
{
}

public sealed class CheckoutDispatcher : ICheckoutDispatcher
{
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="62b3478f5d38e617a8e53bf6"><a href="~/run-actions/62b3478f5d38e617a8e53bf6/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/62b3478f5d38e617a8e53bf6/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
