---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateEntityOptions
example:
- *content
---
`EfCoreTracedAggregateEntityOptions` customizes the table and column names used by event-sourcing entities. The test configures every option in `OnModelCreating`, builds the EF Core model, and asserts the applied table and column names.

```csharp
using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Handlers;
using Xunit;

namespace Savvyio.Extensions.EFCore.Domain.EventSourcing;

public class EfCoreTracedAggregateEntityOptionsTest
{
    [Fact]
    public void AddEventSourcing_ShouldApplyConfiguredTableAndColumnNames()
    {
        var options = new DbContextOptionsBuilder<EventStoreContext>()
            .UseInMemoryDatabase("orders-event-store-schema")
            .Options;
        using var context = new EventStoreContext(options);
        _ = context.Model;

        var configured = context.EventOptions;

        Assert.NotNull(configured);
        Assert.Equal("OrderTimelineEvents", configured!.TableName);
        Assert.Equal("order_id", configured.CompositePrimaryKeyIdColumnName);
        Assert.Equal("aggregate_version", configured.CompositePrimaryKeyVersionColumnName);
        Assert.Equal("recorded_at", configured.TimestampColumnName);
        Assert.Equal("event_type", configured.TypeColumnName);
        Assert.Equal("event_payload", configured.PayloadColumnName);
    }

    public sealed class EventStoreContext : DbContext
    {
        public EventStoreContext(DbContextOptions<EventStoreContext> options) : base(options)
        {
        }

        public EfCoreTracedAggregateEntityOptions? EventOptions { get; private set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.AddEventSourcing<OrderTimeline, Guid>(options =>
            {
                EventOptions = options;
                options.TableName = "OrderTimelineEvents";
                options.CompositePrimaryKeyIdColumnName = "order_id";
                options.CompositePrimaryKeyVersionColumnName = "aggregate_version";
                options.TimestampColumnName = "recorded_at";
                options.TypeColumnName = "event_type";
                options.PayloadColumnName = "event_payload";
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
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4aa88969d2f558ce02bf3081"><a href="~/run-actions/4aa88969d2f558ce02bf3081/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4aa88969d2f558ce02bf3081/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
