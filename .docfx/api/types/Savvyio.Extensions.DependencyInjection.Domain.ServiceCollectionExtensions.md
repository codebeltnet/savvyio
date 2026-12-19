---
uid: Savvyio.Extensions.DependencyInjection.Domain.ServiceCollectionExtensions
example:
- *content
---
Registering DDD aggregate repositories in Savvy I/O involves `AddAggregateRepository` for aggregate persistence, `AddRepository` for read-model repositories, and `AddUnitOfWork` for coordinating saves. Each call takes the service interface, entity type, and key type as type arguments. The example registers all three patterns alongside a shared data source and resolves the aggregate and read-model repositories to show the loaded customer and order id.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq.Expressions;
using System.Threading.Tasks;
using Cuemon.Threading;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Domain;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.Domain;
using IDataSource = Savvyio.IDataSource;
using IUnitOfWork = Savvyio.Domain.IUnitOfWork;
using IAggregateRepository = Savvyio.Domain.IAggregateRepository<OrderAggregate, System.Guid>;
using IRepository = Savvyio.Domain.IRepository<OrderAggregate, System.Guid>;

var services = new ServiceCollection();
services.AddDataSource<OrderDataSource>();
services.AddUnitOfWork<OrderDataSource>();
services.AddAggregateRepository<OrderRepository, OrderAggregate, Guid>();
services.AddRepository<OrderRepository, OrderAggregate, Guid>();

using var provider = services.BuildServiceProvider();
using var scope = provider.CreateScope();
var aggregateRepository = scope.ServiceProvider.GetRequiredService<IAggregateRepository>();
var repository = scope.ServiceProvider.GetRequiredService<IRepository>();
var orderId = Guid.Parse("11111111-1111-1111-1111-111111111111");
var aggregate = await aggregateRepository.GetByIdAsync(orderId);

Console.WriteLine($"AggregateCustomer={aggregate.CustomerId}");
Console.WriteLine($"RepositoryRegistered={repository is not null}");

public sealed class OrderDataSource : IDataSource, IUnitOfWork
{
    public Task SaveChangesAsync(Action<AsyncOptions> setup = null) => Task.CompletedTask;
}

public sealed class OrderAggregate : AggregateRoot<Guid>
{
    public OrderAggregate(Guid id, string customerId) : base(id)
    {
        CustomerId = customerId;
    }

    public string CustomerId { get; private set; }
}

public sealed class OrderRepository : IAggregateRepository
{
    public OrderRepository(IDataSource dataSource) { }

    public void Add(OrderAggregate entity) { }
    public void AddRange(IEnumerable<OrderAggregate> entities) { }
    public Task<IEnumerable<OrderAggregate>> FindAllAsync(Expression<Func<OrderAggregate, bool>> predicate = null, Action<AsyncOptions> setup = null) => Task.FromResult<IEnumerable<OrderAggregate>>(Array.Empty<OrderAggregate>());
    public Task<OrderAggregate> FindAsync(Expression<Func<OrderAggregate, bool>> predicate, Action<AsyncOptions> setup = null) => Task.FromResult(new OrderAggregate(Guid.NewGuid(), "ALFKI"));
    public Task<OrderAggregate> GetByIdAsync(Guid id, Action<AsyncOptions> setup = null) => Task.FromResult(new OrderAggregate(id, "ALFKI"));
    public void Remove(OrderAggregate entity) { }
    public void RemoveRange(IEnumerable<OrderAggregate> entities) { }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="79613bfbc121a30ae1a01237"><a href="~/run-actions/79613bfbc121a30ae1a01237/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/79613bfbc121a30ae1a01237/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
