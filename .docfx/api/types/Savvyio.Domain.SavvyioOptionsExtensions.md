---
uid: Savvyio.Domain.SavvyioOptionsExtensions
example:
- *content
---
This example shows how to register a domain-event handler together with the default domain event dispatcher.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Domain;
using Savvyio.Handlers;

var configured = new SavvyioOptions()
    .AddDomainEventHandler<AccountOpenedHandler>()
    .AddDomainEventDispatcher();

Console.WriteLine($"HandlerImplementationTypes={configured.HandlerImplementationTypes.Count}");
Console.WriteLine($"DispatcherImplementationTypes={configured.DispatcherImplementationTypes.Count}");

public sealed class AccountOpenedHandler : IDomainEventHandler
{
    public IFireForgetActivator<IDomainEvent> Delegates => HandlerFactory.CreateFireForget<IDomainEvent>(registry => registry.Register<AccountOpenedEvent>(_ => { }));
}

public sealed record AccountOpenedEvent(string AccountId) : Request, IDomainEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4f2eaf2f7cc7734e698db43c"><a href="~/run-actions/4f2eaf2f7cc7734e698db43c/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4f2eaf2f7cc7734e698db43c/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
