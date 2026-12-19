---
uid: Savvyio.Extensions.EFCore.Domain.EfCoreAggregateDataSource
example:
- *content
---
`EfCoreAggregateDataSource` persists aggregate roots and dispatches their domain events when changes are saved. The test adds an order through `EfCoreAggregateRepository`, saves the source, and asserts the published event and the stored aggregate.

```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.EFCore.Domain;
using Xunit;

namespace Savvyio.Extensions.EFCore.Domain;

public class EfCoreAggregateDataSourceTest
{
    [Fact]
    public async Task SaveChangesAsync_ShouldPublishDomainEventsAndPersistAggregate()
    {
        var dispatcher = new RecordingDomainEventDispatcher();
        var options = new EfCoreDataSourceOptions
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("orders-aggregates").EnableDetailedErrors(),
            ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id)
        };
        using var source = new OrderingDataSource(dispatcher, options);
        var repository = new EfCoreAggregateRepository<OrderAggregate, Guid>(source);
        var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
        repository.Add(OrderAggregate.Place(id, "PO-2048"));
        await source.SaveChangesAsync();

        var stored = await source.Set<OrderAggregate>().FindAsync(id);

        Assert.Equal(new[] { "PO-2048" }, dispatcher.Published.OfType<OrderPlaced>().Select(orderEvent => orderEvent.OrderNumber).ToArray());
        Assert.NotNull(stored);
        Assert.Equal("PO-2048", stored!.OrderNumber);
    }

    public sealed class OrderingDataSource : EfCoreAggregateDataSource
    {
        public OrderingDataSource(IDomainEventDispatcher dispatcher, EfCoreDataSourceOptions options) : base(dispatcher, options)
        {
        }
    }

    public sealed class RecordingDomainEventDispatcher : IDomainEventDispatcher
    {
        public List<IDomainEvent> Published { get; } = new();

        public void Raise(IDomainEvent request)
        {
            Published.Add(request);
        }

        public Task RaiseAsync(IDomainEvent request, Action<Cuemon.Threading.AsyncOptions> setup = null)
        {
            Published.Add(request);
            return Task.CompletedTask;
        }
    }

    public sealed class OrderAggregate : Aggregate<Guid, IDomainEvent>, IAggregateRoot<IDomainEvent, Guid>
    {
        private OrderAggregate()
        {
        }

        private OrderAggregate(Guid id, string orderNumber) : base(id)
        {
            OrderNumber = orderNumber;
            AddEvent(new OrderPlaced(orderNumber));
        }

        public string OrderNumber { get; private set; } = string.Empty;

        public static OrderAggregate Place(Guid id, string orderNumber)
        {
            return new OrderAggregate(id, orderNumber);
        }
    }

    public sealed record OrderPlaced(string OrderNumber) : DomainEvent;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="b56569fa15c616ae65f47298"><a href="~/run-actions/b56569fa15c616ae65f47298/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/b56569fa15c616ae65f47298/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
