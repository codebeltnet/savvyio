---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateRepository`2
example:
- *content
---
`EfCoreTracedAggregateRepository<T, TKey>` stores traced aggregate events in EF Core and rehydrates the aggregate with a marshaller. The test adds an order timeline, saves it, loads it with `GetByIdAsync`, and asserts the restored order number and version.

```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.Text.Json;
using Savvyio.Handlers;
using Xunit;

namespace Savvyio.Extensions.EFCore.Domain.EventSourcing;

public class EfCoreTracedAggregateRepositoryTest
{
    [Fact]
    public async Task GetByIdAsync_ShouldRehydrateTracedAggregate()
    {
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

        Assert.NotNull(loaded);
        Assert.Equal("PO-8001", loaded!.OrderNumber);
        Assert.Equal(1L, loaded.Version);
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
<div class="docfx-run-actions" data-example-id="f18af20306e3861ff38aa5c2"><a href="~/run-actions/f18af20306e3861ff38aa5c2/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f18af20306e3861ff38aa5c2/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
