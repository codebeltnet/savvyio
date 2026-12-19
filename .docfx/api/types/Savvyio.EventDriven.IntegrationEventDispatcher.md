---
uid: Savvyio.EventDriven.IntegrationEventDispatcher
example:
- *content
---
`IntegrationEventDispatcher` routes an integration event to all registered `IIntegrationEventHandler` implementations through a `ServiceLocator`. Register the handler and create the dispatcher with a service locator that resolves handlers by their service type.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using Savvyio;
using Savvyio.Dispatchers;
using Savvyio.EventDriven;
using Savvyio.Handlers;

var handler = new AccountCreatedHandler();
var locator = new ServiceLocator(serviceType =>
    serviceType == typeof(IIntegrationEventHandler) ? new[] { handler } : Array.Empty<object>());
var dispatcher = new IntegrationEventDispatcher(locator);
dispatcher.Publish(new AccountCreatedEvent("ACC-42", "alice@example.com"));

Console.WriteLine($"NotifiedEmails={string.Join(",", handler.NotifiedEmails)}");

public sealed class AccountCreatedHandler : IIntegrationEventHandler
{
    public List<string> NotifiedEmails { get; } = new();

    public IFireForgetActivator<IIntegrationEvent> Delegates =>
        HandlerFactory.CreateFireForget<IIntegrationEvent>(r =>
            r.Register<AccountCreatedEvent>(e => NotifiedEmails.Add(e.Email)));
}

public sealed record AccountCreatedEvent(string AccountId, string Email) : Request, IIntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="ec9e613118f9f95bd690753a"><a href="~/run-actions/ec9e613118f9f95bd690753a/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ec9e613118f9f95bd690753a/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
