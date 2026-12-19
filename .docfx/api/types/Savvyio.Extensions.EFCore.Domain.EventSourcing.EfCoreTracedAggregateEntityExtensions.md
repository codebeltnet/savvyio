---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateEntityExtensions
example:
- *content
---
`EfCoreTracedAggregateEntityExtensions.ToTracedDomainEvent<TEntity, TKey>` rehydrates an `EfCoreTracedAggregateEntity<TEntity, TKey>` row back into the corresponding `ITracedDomainEvent` by deserializing the payload with the supplied marshaller. The example creates a traced entity from an aggregate event, converts it back with `JsonMarshaller`, and prints the restored order ID and order number.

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
var aggregate = new OrderTimeline(id, "PO-7001");
var marshaller = new JsonMarshaller();
var entity = new EfCoreTracedAggregateEntity<OrderTimeline, Guid>(aggregate, aggregate.Events.Single(), marshaller);
var rehydrated = (OrderPlaced)entity.ToTracedDomainEvent(typeof(OrderPlaced), marshaller);

Console.WriteLine($"OrderId={rehydrated.OrderId}");
Console.WriteLine($"OrderNumber={rehydrated.OrderNumber}");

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
