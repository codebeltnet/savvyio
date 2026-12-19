---
uid: Savvyio.HandlerServiceTypeImplementationModel
example:
- *content
---
`HandlerServiceTypeImplementationModel` describes one handler implementation and its delegate entries in a discovery model. The example resolves the descriptor, obtains the command handler implementation, and prints its name and delegate request types.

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
var discovery = descriptor.GenerateHandlerDiscoveries().Single(model => model.AbstractionType == nameof(ICommandHandler));
HandlerServiceTypeImplementationModel implementation = discovery.Assemblies.Single().Implementations.Single();

Console.WriteLine($"Name={implementation.Name}");
Console.WriteLine($"Delegates={implementation.Delegates.Count()}");
Console.WriteLine($"FirstRequest={implementation.Delegates.First().Type}");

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
<div class="docfx-run-actions" data-example-id="5c3cc9c57ad95be66d3239ec"><a href="~/run-actions/5c3cc9c57ad95be66d3239ec/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/5c3cc9c57ad95be66d3239ec/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
