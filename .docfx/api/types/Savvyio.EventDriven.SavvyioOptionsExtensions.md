---
uid: Savvyio.EventDriven.SavvyioOptionsExtensions
example:
- *content
---
This example shows how to register an integration-event handler together with the default integration event dispatcher.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.EventDriven;
using Savvyio.Handlers;

var options = new SavvyioOptions()
    .AddIntegrationEventHandler<MemberCreatedHandler>()
    .AddIntegrationEventDispatcher();

Console.WriteLine($"HandlerImplementationTypes={options.HandlerImplementationTypes.Count}");
Console.WriteLine($"DispatcherImplementationTypes={options.DispatcherImplementationTypes.Count}");

public sealed class MemberCreatedHandler : IIntegrationEventHandler
{
    public IFireForgetActivator<IIntegrationEvent> Delegates => HandlerFactory.CreateFireForget<IIntegrationEvent>(registry => registry.Register<MemberCreatedEvent>(_ => { }));
}

public sealed record MemberCreatedEvent(string MemberId) : Request, IIntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="e2518eddbe89aae635907ae5"><a href="~/run-actions/e2518eddbe89aae635907ae5/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/e2518eddbe89aae635907ae5/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
