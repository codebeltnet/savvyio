---
uid: Savvyio.Extensions.SavvyioOptionsExtensions
example:
- *content
---
`SavvyioOptionsExtensions` registers `Mediator` and enables automatic dispatcher and handler discovery on `SavvyioOptions`. The example chains the calls and verifies that the mediator, the command dispatcher, and a sample handler are registered.

```csharp
// Program.cs
using System;
using System.Linq;
using Savvyio;
using Savvyio.Commands;
using Savvyio.Dispatchers;
using Savvyio.Extensions;
using Savvyio.Handlers;

var options = new SavvyioOptions()
    .AddMediator<Mediator>()
    .UseAutomaticDispatcherDiscovery(bruteAssemblyScanning: true)
    .UseAutomaticHandlerDiscovery();

Console.WriteLine($"MediatorRegistered={options.DispatcherImplementationTypes.Contains(typeof(Mediator))}");
Console.WriteLine($"DispatcherDiscovered={options.DispatcherImplementationTypes.Contains(typeof(CommandDispatcher))}");
Console.WriteLine($"HandlerDiscovered={options.HandlerImplementationTypes.Contains(typeof(SampleHandler))}");
Console.WriteLine($"HandlerContract={options.HandlerServiceTypes.Contains(typeof(ISampleHandler))}");

public interface ISampleHandler : ICommandHandler
{
}

public sealed class SampleHandler : ISampleHandler
{
    public IFireForgetActivator<ICommand> Delegates =>
        HandlerFactory.CreateFireForget<ICommand>(r => r.Register<SampleCommand>(_ => { }));
}

public sealed record SampleCommand : Request, ICommand;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="db18270c501b56755ec0d767"><a href="~/run-actions/db18270c501b56755ec0d767/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/db18270c501b56755ec0d767/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

