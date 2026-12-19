---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateEntityOptions
example:
- *content
---
`EfCoreTracedAggregateEntityOptions` customizes the event-store table name and column names used by `ModelBuilderExtensions.AddEventSourcing`. The example builds an EF Core in-memory model with custom table and column names and prints the configured values when the model is created.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Handlers;

var options = new DbContextOptionsBuilder<EventStoreContext>()
    .UseInMemoryDatabase("orders-event-store-schema")
    .Options;
using var context = new EventStoreContext(options);
_ = context.Model;

public sealed class EventStoreContext : DbContext
{
    public EventStoreContext(DbContextOptions<EventStoreContext> options) : base(options)
    {
    }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.AddEventSourcing<OrderTimeline, Guid>(options =>
        {
            options.TableName = "OrderTimelineEvents";
            options.CompositePrimaryKeyIdColumnName = "order_id";
            options.CompositePrimaryKeyVersionColumnName = "aggregate_version";
            options.TimestampColumnName = "recorded_at";
            options.TypeColumnName = "event_type";
            options.PayloadColumnName = "event_payload";

            Console.WriteLine($"TableName={options.TableName}");
            Console.WriteLine($"IdColumn={options.CompositePrimaryKeyIdColumnName}");
            Console.WriteLine($"VersionColumn={options.CompositePrimaryKeyVersionColumnName}");
            Console.WriteLine($"TimestampColumn={options.TimestampColumnName}");
            Console.WriteLine($"TypeColumn={options.TypeColumnName}");
            Console.WriteLine($"PayloadColumn={options.PayloadColumnName}");
        });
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
