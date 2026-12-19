---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateRepository`2
example:
- *content
---
`EfCoreTracedAggregateRepository<TAggregateRoot, TKey>` stores and loads event-sourced aggregates by writing and reading individual traced domain event rows. The example configures an EF Core in-memory context with `AddEventSourcing`, appends an order event, saves, and rehydrates the aggregate with `GetByIdAsync` to print the restored order number and version.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.Text.Json;
using Savvyio.Handlers;
using Savvyio.Extensions.EFCore;

var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => builder.UseInMemoryDatabase("orders-event-sourcing"),
    ModelConstructor = modelBuilder => modelBuilder.AddEventSourcing<OrderTimeline, Guid>()
};
using var source = new EfCoreDataSource(options);
var repository = new EfCoreTracedAggregateRepository<OrderTimeline, Guid>(source, new JsonMarshaller());
repository.Add(new OrderTimeline(id, "PO-8001"));
await source.SaveChangesAsync();

var loaded = await repository.GetByIdAsync(id);

Console.WriteLine($"LoadedOrder={loaded.OrderNumber}");
Console.WriteLine($"Version={loaded.Version}");

public sealed class OrderTimeline : TracedAggregateRoot<Guid>
{
    public OrderTimeline(Guid id, string orderNumber) : base()
    {
        AddEvent(new OrderPlaced(id, orderNumber));
    }

    private OrderTimeline(Guid id, IEnumerable<ITracedDomainEvent> events) : base(id, events)
    {
    }

    public string OrderNumber { get; private set; } = string.Empty;

    protected override void RegisterDelegates(IFireForgetRegistry<ITracedDomainEvent> handler)
    {
        handler.Register<OrderPlaced>(e =>
        {
            Id = e.OrderId;
            OrderNumber = e.OrderNumber;
        });
    }
}

public sealed record OrderPlaced(Guid OrderId, string OrderNumber) : TracedDomainEvent;
```
