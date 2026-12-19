---
uid: Savvyio.HandlerServicesDescriptor
example:
- *content
---
`HandlerServicesDescriptor` reports the handler services discovered from an assembly. The example enables the descriptor through dependency injection, generates handler discoveries, and prints the abstraction counts and report content.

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

Console.WriteLine($"Abstraction={discovery.AbstractionType}");
Console.WriteLine($"Implementations={discovery.ImplementationsCount}");
Console.WriteLine($"ReportHasHandler={descriptor.ToString().Contains("<CreateOrderHandler>")}");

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
<div class="docfx-run-actions" data-example-id="9d7d53a83f36223e157b3979"><a href="~/run-actions/9d7d53a83f36223e157b3979/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/9d7d53a83f36223e157b3979/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


