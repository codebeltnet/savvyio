---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.ModelBuilderExtensions
example:
- *content
---
`ModelBuilderExtensions.AddEventSourcing<TEntity, TKey>` registers the EF Core entity that stores traced domain events and configures its table name and key. The example calls `AddEventSourcing` in `OnModelCreating` for an `EfCoreDbContext`, builds the model with an in-memory provider, and prints the configured table name and primary key properties.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Handlers;

var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => builder.UseInMemoryDatabase("orders-event-sourcing-schema")
};
using var context = new EventStoreContext(options);
var entityType = context.Model.FindEntityType(typeof(EfCoreTracedAggregateEntity<OrderTimeline, Guid>));

Console.WriteLine($"TableName={entityType?.GetTableName()}");
Console.WriteLine($"PrimaryKey={string.Join(",", entityType?.FindPrimaryKey()?.Properties.Select(property => property.Name) ?? Array.Empty<string>())}");

public sealed class EventStoreContext : EfCoreDbContext
{
    public EventStoreContext(EfCoreDataSourceOptions options) : base(options)
    {
    }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);
        modelBuilder.AddEventSourcing<OrderTimeline, Guid>(eventOptions => eventOptions.TableName = "OrderTimelineEvents");
    }
}

public sealed class OrderTimeline : TracedAggregateRoot<Guid>
{
    public OrderTimeline(Guid id, string orderNumber) : base()
    {
        AddEvent(new OrderPlaced(id, orderNumber));
    }

    private OrderTimeline(Guid id, IEnumerable<ITracedDomainEvent> events) : base(id, events)
    {
    }

    protected override void RegisterDelegates(IFireForgetRegistry<ITracedDomainEvent> handler)
    {
        handler.Register<OrderPlaced>(_ => { });
    }
}

public sealed record OrderPlaced(Guid OrderId, string OrderNumber) : TracedDomainEvent;
```
