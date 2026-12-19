---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateEntityExtensions
example:
- *content
---
`ToTracedDomainEvent` deserializes the stored payload of an `EfCoreTracedAggregateEntity` back into the domain event type. The test creates an entity from an order event, rehydrates it with `ToTracedDomainEvent`, and asserts its order ID and number.

```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.Text.Json;
using Savvyio.Handlers;
using Xunit;

namespace Savvyio.Extensions.EFCore.Domain.EventSourcing;

public class EfCoreTracedAggregateEntityExtensionsTest
{
    [Fact]
    public void ToTracedDomainEvent_ShouldRehydrateSerializedDomainEvent()
    {
        var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
        var aggregate = new OrderTimeline(id, "PO-7001");
        var marshaller = new JsonMarshaller();
        var entity = new EfCoreTracedAggregateEntity<OrderTimeline, Guid>(aggregate, aggregate.Events.Single(), marshaller);
        var rehydrated = (OrderPlaced)entity.ToTracedDomainEvent(typeof(OrderPlaced), marshaller);

        Assert.Equal(id, rehydrated.OrderId);
        Assert.Equal("PO-7001", rehydrated.OrderNumber);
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

        public string OrderNumber { get; private set; } = string.Empty;

        protected override void RegisterDelegates(IFireForgetRegistry<ITracedDomainEvent> handler)
        {
            handler.Register<OrderPlaced>(orderEvent =>
            {
                Id = orderEvent.OrderId;
                OrderNumber = orderEvent.OrderNumber;
            });
        }
    }

    public sealed record OrderPlaced(Guid OrderId, string OrderNumber) : TracedDomainEvent;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="d630c836547c6dcb03fac2a5"><a href="~/run-actions/d630c836547c6dcb03fac2a5/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/d630c836547c6dcb03fac2a5/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
