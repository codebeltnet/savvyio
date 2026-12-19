---
uid: Savvyio.Domain.DomainEventDispatcherExtensions
example:
- *content
---
This example shows how to flush the pending events collected by an aggregate through IDomainEventDispatcher. The sample raises one batch synchronously and a second batch asynchronously so both RaiseMany and RaiseManyAsync are exercised in the workflow that clears the aggregate event list.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Dispatchers;
using Savvyio.Domain;
using Savvyio.Handlers;

var handler = new AccountOpenedHandler();
var dispatcher = new DomainEventDispatcher(new ServiceLocator(serviceType => serviceType == typeof(IDomainEventHandler) ? new[] { handler } : []));

var syncAggregate = new AccountAggregate();
syncAggregate.Record(new AccountOpenedEvent("ACC-42"));
dispatcher.RaiseMany(syncAggregate);

var asyncAggregate = new AccountAggregate();
asyncAggregate.Record(new AccountOpenedEvent("ACC-43"));
await dispatcher.RaiseManyAsync(asyncAggregate).ConfigureAwait(false);

Console.WriteLine($"SyncCleared={syncAggregate.Events.Count == 0}");
Console.WriteLine($"AsyncCleared={asyncAggregate.Events.Count == 0}");
Console.WriteLine($"Raised={string.Join(",", handler.ProcessedAccounts)}");

public sealed class AccountAggregate : IAggregateRoot<AccountOpenedEvent>
{
    private readonly List<AccountOpenedEvent> _events = new();
    public IMetadataDictionary Metadata { get; } = new MetadataDictionary();
    public IReadOnlyList<AccountOpenedEvent> Events => _events;
    public void Record(AccountOpenedEvent e) => _events.Add(e);
    public void RemoveAllEvents() => _events.Clear();
}

public sealed class AccountOpenedHandler : IDomainEventHandler
{
    public List<string> ProcessedAccounts { get; } = new();

    public IFireForgetActivator<IDomainEvent> Delegates => HandlerFactory.CreateFireForget<IDomainEvent>(registry =>
    {
        registry.Register<AccountOpenedEvent>(e => ProcessedAccounts.Add(e.AccountId));
        registry.RegisterAsync<AccountOpenedEvent>(e =>
        {
            ProcessedAccounts.Add(e.AccountId);
            return Task.CompletedTask;
        });
    });
}

public sealed record AccountOpenedEvent(string AccountId) : Request, IDomainEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="b4c7a849798c2c71a901e2e6"><a href="~/run-actions/b4c7a849798c2c71a901e2e6/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/b4c7a849798c2c71a901e2e6/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
