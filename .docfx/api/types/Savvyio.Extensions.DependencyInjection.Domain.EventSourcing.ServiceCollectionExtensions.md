---
uid: Savvyio.Extensions.DependencyInjection.Domain.EventSourcing.ServiceCollectionExtensions
example:
- *content
---
`AddTracedAggregateRepository` binds `ITracedAggregateRepository<TEntity, TKey>` to its implementation. Call it alongside `AddDataSource` and `AddUnitOfWork` to complete the event-sourcing persistence registration. The example registers an event store source, its unit of work, and a traced aggregate repository, then resolves the repository and loads an order history by id.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq.Expressions;
using System.Threading.Tasks;
using Cuemon.Threading;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Domain;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.Domain;
using Savvyio.Extensions.DependencyInjection.Domain.EventSourcing;
using IDataSource = Savvyio.IDataSource;
using IUnitOfWork = Savvyio.Domain.IUnitOfWork;
using ITracedAggregateRepository = Savvyio.Domain.EventSourcing.ITracedAggregateRepository<OrderHistory, System.Guid>;

var services = new ServiceCollection();
services.AddDataSource<EventStoreSource>();
services.AddUnitOfWork<EventStoreSource>();
services.AddTracedAggregateRepository<OrderHistoryRepository, OrderHistory, Guid>();

using var provider = services.BuildServiceProvider();
using var scope = provider.CreateScope();
var repository = scope.ServiceProvider.GetRequiredService<ITracedAggregateRepository>();
var orderId = Guid.Parse("11111111-1111-1111-1111-111111111111");
var history = await repository.GetByIdAsync(orderId);

Console.WriteLine($"LoadedOrder={history.Id}");
Console.WriteLine($"Version={history.Version}");

public sealed class EventStoreSource : IDataSource, IUnitOfWork
{
    public Task SaveChangesAsync(Action<AsyncOptions> setup = null) => Task.CompletedTask;
}

public sealed class OrderHistory : ITracedAggregateRoot<Guid>
{
    public OrderHistory() { }

    public OrderHistory(Guid id)
    {
        Id = id;
    }

    public long Version => 0;
    public IReadOnlyList<ITracedDomainEvent> Events => Array.Empty<ITracedDomainEvent>();
    public void RemoveAllEvents() { }
    public IMetadataDictionary Metadata { get; } = new MetadataDictionary();
    public Guid Id { get; } = Guid.NewGuid();
}

public sealed class OrderHistoryRepository : ITracedAggregateRepository
{
    public OrderHistoryRepository(Savvyio.IDataSource source) { }
    public void Add(OrderHistory entity) { }
    public void AddRange(IEnumerable<OrderHistory> entities) { }
    public void Remove(OrderHistory entity) { }
    public void RemoveRange(IEnumerable<OrderHistory> entities) { }
    public Task<OrderHistory> FindAsync(Expression<Func<OrderHistory, bool>> predicate, Action<AsyncOptions> setup = null) => Task.FromResult(new OrderHistory());
    public Task<IEnumerable<OrderHistory>> FindAllAsync(Expression<Func<OrderHistory, bool>> predicate = null, Action<AsyncOptions> setup = null) => Task.FromResult<IEnumerable<OrderHistory>>(Array.Empty<OrderHistory>());
    public Task<OrderHistory> GetByIdAsync(Guid id, Action<AsyncOptions> setup = null) => Task.FromResult(new OrderHistory(id));
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="99893237118458f3abd6def9"><a href="~/run-actions/99893237118458f3abd6def9/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/99893237118458f3abd6def9/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->




