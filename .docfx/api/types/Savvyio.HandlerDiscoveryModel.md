---
uid: Savvyio.HandlerDiscoveryModel
example:
- *content
---
`HandlerDiscoveryModel` summarizes a handler abstraction, its implementations, delegates, and assemblies discovered by `HandlerServicesDescriptor`. The example enables the descriptor in dependency injection, discovers the command handler, and prints the model counts.

```csharp
// Program.cs
using System;
using System.Linq;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Commands;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Handlers;

var services = new ServiceCollection();
services.AddSavvyIO(options => options.EnableHandlerServicesDescriptor().AddHandlers(typeof(CreateOrderHandler).Assembly));
services.AddHandlerServicesDescriptor();
using var provider = services.BuildServiceProvider();
var descriptor = provider.GetRequiredService<HandlerServicesDescriptor>();
HandlerDiscoveryModel model = descriptor.GenerateHandlerDiscoveries().Single(discovery => discovery.AbstractionType == nameof(ICommandHandler));

Console.WriteLine($"Abstraction={model.AbstractionType}");
Console.WriteLine($"Implementations={model.ImplementationsCount}");
Console.WriteLine($"Delegates={model.DelegatesCount}");
Console.WriteLine($"Assemblies={model.Assemblies.Count()}");

public sealed class CreateOrderHandler : CommandHandler
{
    protected override void RegisterDelegates(IFireForgetRegistry<ICommand> handlers)
    {
        handlers.Register<CreateOrderCommand>(_ => { });
    }
}

public sealed record CreateOrderCommand(string OrderId) : Request, ICommand;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="44e601503179b9ca20b01f61"><a href="~/run-actions/44e601503179b9ca20b01f61/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/44e601503179b9ca20b01f61/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
