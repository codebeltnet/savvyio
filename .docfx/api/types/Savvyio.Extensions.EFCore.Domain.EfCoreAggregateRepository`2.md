---
uid: Savvyio.Extensions.EFCore.Domain.EfCoreAggregateRepository`2
example:
- *content
---
`EfCoreAggregateRepository<TAggregateRoot, TKey>` provides EF Core persistence for aggregate roots. Subclass it to expose a query such as `FindPriorityOrdersAsync`, add aggregates, save through the data source, and read the filtered result. The example uses an EF Core in-memory database and prints the priority order number.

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

var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => builder.UseInMemoryDatabase("orders-priority"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id)
};
using var source = new OrderingDataSource(options);
var repository = new OrderingRepository(source);
repository.Add(OrderAggregate.Place(Guid.Parse("11111111-1111-1111-1111-111111111111"), "PO-4096", true));
repository.Add(OrderAggregate.Place(Guid.Parse("22222222-2222-2222-2222-222222222222"), "PO-4097", false));
await source.SaveChangesAsync();

var priority = await repository.FindPriorityOrdersAsync();

Console.WriteLine($"Priority={string.Join(",", priority.Select(order => order.OrderNumber))}");

public sealed class OrderingDataSource : EfCoreDataSource
{
    public OrderingDataSource(EfCoreDataSourceOptions options) : base(options)
    {
    }
}

public sealed class OrderingRepository : EfCoreAggregateRepository<OrderAggregate, Guid>
{
    public OrderingRepository(IEfCoreDataSource source) : base(source)
    {
    }

    public Task<IEnumerable<OrderAggregate>> FindPriorityOrdersAsync()
    {
        return FindAllAsync(order => order.IsPriority);
    }
}

public sealed class OrderAggregate : Aggregate<Guid, IDomainEvent>, IAggregateRoot<IDomainEvent, Guid>
{
    private OrderAggregate()
    {
    }

    private OrderAggregate(Guid id, string orderNumber, bool isPriority) : base(id)
    {
        OrderNumber = orderNumber;
        IsPriority = isPriority;
        AddEvent(new OrderPlaced(orderNumber));
    }

    public string OrderNumber { get; private set; } = string.Empty;

    public bool IsPriority { get; private set; }

    public static OrderAggregate Place(Guid id, string orderNumber, bool isPriority)
    {
        return new OrderAggregate(id, orderNumber, isPriority);
    }
}

public sealed record OrderPlaced(string OrderNumber) : DomainEvent;
```
