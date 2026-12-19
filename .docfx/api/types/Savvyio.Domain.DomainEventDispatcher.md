---
uid: Savvyio.Domain.DomainEventDispatcher
example:
- *content
---
This example shows how to route an in-process domain event to a registered handler through the default domain event dispatcher. The setup keeps the aggregate logic isolated while the handler records which account events were observed.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using Savvyio;
using Savvyio.Dispatchers;
using Savvyio.Domain;
using Savvyio.Handlers;

var handler = new AccountOpenedHandler();
var dispatcher = new DomainEventDispatcher(new ServiceLocator(serviceType => serviceType == typeof(IDomainEventHandler) ? new[] { handler } : []));
dispatcher.Raise(new AccountOpenedEvent("ACC-42"));

Console.WriteLine($"ProcessedAccounts={string.Join(",", handler.ProcessedAccounts)}");

public sealed class AccountOpenedHandler : IDomainEventHandler
{
    public List<string> ProcessedAccounts { get; } = new();
    public IFireForgetActivator<IDomainEvent> Delegates => HandlerFactory.CreateFireForget<IDomainEvent>(registry => registry.Register<AccountOpenedEvent>(e => ProcessedAccounts.Add(e.AccountId)));
}

public sealed record AccountOpenedEvent(string AccountId) : Request, IDomainEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="84029c4b3c021fe5a642151a"><a href="~/run-actions/84029c4b3c021fe5a642151a/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/84029c4b3c021fe5a642151a/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
