---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateEntity`2
example:
- *content
---
`EfCoreTracedAggregateEntity<TEntity, TKey>` is the EF Core entity class that stores one traced domain event row in the event-store table. The example creates a traced entity from an aggregate and its domain event using `JsonMarshaller`, then prints the stored aggregate ID, version, and whether a payload was serialized.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.Text.Json;
using Savvyio.Handlers;

var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
var aggregate = new OrderTimeline(id, "PO-6001");
var entity = new EfCoreTracedAggregateEntity<OrderTimeline, Guid>(aggregate, aggregate.Events.Single(), new JsonMarshaller());

Console.WriteLine($"Id={entity.Id}");
Console.WriteLine($"Version={entity.Version}");
Console.WriteLine($"HasPayload={entity.Payload.Length > 0}");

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
