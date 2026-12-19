---
uid: Savvyio.HandlerServiceAssemblyModel
example:
- *content
---
`HandlerServiceAssemblyModel` identifies the assembly and namespace that contain discovered handler implementations. The example resolves the descriptor from dependency injection and prints the assembly model summary for a command handler.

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
HandlerServiceAssemblyModel assemblyModel = discovery.Assemblies.Single();

Console.WriteLine($"HasAssemblyName={!string.IsNullOrWhiteSpace(assemblyModel.Name)}");
Console.WriteLine($"Implementations={assemblyModel.Implementations.Count()}");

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
<div class="docfx-run-actions" data-example-id="6a7e9b828f3afa5400da8676"><a href="~/run-actions/6a7e9b828f3afa5400da8676/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/6a7e9b828f3afa5400da8676/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

