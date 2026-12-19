---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateEntity`2
example:
- *content
---
`EfCoreTracedAggregateEntity<TEntity, TKey>` turns a traced aggregate event into an EF Core-compatible row. The test constructs an entity from an order event and asserts the captured identifier, version, and serialized payload.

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

public class EfCoreTracedAggregateEntityTest
{
    [Fact]
    public void Constructor_ShouldCaptureAggregateIdentityVersionAndPayload()
    {
        var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
        var aggregate = new OrderTimeline(id, "PO-6001");
        var entity = new EfCoreTracedAggregateEntity<OrderTimeline, Guid>(aggregate, aggregate.Events.Single(), new JsonMarshaller());

        Assert.Equal(id, entity.Id);
        Assert.Equal(1L, entity.Version);
        Assert.NotEmpty(entity.Payload);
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
<div class="docfx-run-actions" data-example-id="b5925c78981c341b8f2546b7"><a href="~/run-actions/b5925c78981c341b8f2546b7/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/b5925c78981c341b8f2546b7/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
