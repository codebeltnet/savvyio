---
uid: Savvyio.Extensions.EFCore.Domain.EfCoreAggregateDataSource
example:
- *content
---
`EfCoreAggregateDataSource` is the domain-scoped EF Core data source that raises domain events before saving changes. Subclass it with the specific `DbContext` configuration, add an aggregate through `EfCoreAggregateRepository`, save, and read the stored aggregate back. The example uses an EF Core in-memory database and prints the published event and stored order number.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.EFCore.Domain;

var dispatcher = new RecordingDomainEventDispatcher();
var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => builder.UseInMemoryDatabase("orders-aggregates").EnableDetailedErrors(),
    ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id)
};
using var source = new OrderingDataSource(dispatcher, options);
var repository = new EfCoreAggregateRepository<OrderAggregate, Guid>(source);
var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
repository.Add(OrderAggregate.Place(id, "PO-2048"));
await source.SaveChangesAsync();

var stored = await source.Set<OrderAggregate>().FindAsync(id);

Console.WriteLine($"Published={string.Join(",", dispatcher.Published.OfType<OrderPlaced>().Select(e => e.OrderNumber))}");
Console.WriteLine($"Stored={stored?.OrderNumber}");

public sealed class OrderingDataSource : EfCoreAggregateDataSource
{
    public OrderingDataSource(IDomainEventDispatcher dispatcher, EfCoreDataSourceOptions options) : base(dispatcher, options)
    {
    }
}

public sealed class RecordingDomainEventDispatcher : IDomainEventDispatcher
{
    public List<IDomainEvent> Published { get; } = new();

    public void Raise(IDomainEvent request)
    {
        Published.Add(request);
    }

    public Task RaiseAsync(IDomainEvent request, Action<Cuemon.Threading.AsyncOptions> setup = null)
    {
        Published.Add(request);
        return Task.CompletedTask;
    }
}

public sealed class OrderAggregate : Aggregate<Guid, IDomainEvent>, IAggregateRoot<IDomainEvent, Guid>
{
    private OrderAggregate()
    {
    }

    private OrderAggregate(Guid id, string orderNumber) : base(id)
    {
        OrderNumber = orderNumber;
        AddEvent(new OrderPlaced(orderNumber));
    }

    public string OrderNumber { get; private set; } = string.Empty;

    public static OrderAggregate Place(Guid id, string orderNumber)
    {
        return new OrderAggregate(id, orderNumber);
    }
}

public sealed record OrderPlaced(string OrderNumber) : DomainEvent;
```
