---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.ModelBuilderExtensions
example:
- *content
---
`AddEventSourcing` configures an `EfCoreTracedAggregateEntity` for a traced aggregate type. The test defines a context that sets a custom table name, builds the model, and asserts the entity table name and composite primary key columns.

```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Handlers;
using Xunit;

namespace Savvyio.Extensions.EFCore.Domain.EventSourcing;

public class ModelBuilderExtensionsTest
{
    [Fact]
    public void AddEventSourcing_ShouldConfigureEntityTableAndCompositeKey()
    {
        var options = new EfCoreDataSourceOptions
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("orders-event-sourcing-schema")
        };
        using var context = new EventStoreContext(options);
        var entityType = context.Model.FindEntityType(typeof(EfCoreTracedAggregateEntity<OrderTimeline, Guid>));

        Assert.NotNull(entityType);
        Assert.Equal("OrderTimelineEvents", entityType!.GetTableName());
        var keyNames = entityType.FindPrimaryKey()?.Properties.Select(property => property.Name).ToArray();
        Assert.NotNull(keyNames);
        Assert.Equal(new[] { "Id", "Version" }, keyNames!);
    }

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
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4228890867dcdf9eaddc0ab2"><a href="~/run-actions/4228890867dcdf9eaddc0ab2/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4228890867dcdf9eaddc0ab2/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
