---
uid: Savvyio.Extensions.EFCore.Domain.DomainEventDispatcherExtensions
example:
- *content
---
`RaiseMany` and `RaiseManyAsync` dispatch the pending domain events of tracked aggregates in an EF Core context. The test places two orders, raises the events synchronously and asynchronously, and asserts both published events and cleared aggregate event buffers.

```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain;
using Savvyio.Extensions.EFCore.Domain;
using Xunit;

namespace Savvyio.Extensions.EFCore.Domain;

public class DomainEventDispatcherExtensionsTest
{
    [Fact]
    public async Task RaiseMany_ShouldPublishAndClearPendingDomainEvents()
    {
        var dispatcher = new RecordingDomainEventDispatcher();
        var options = new DbContextOptionsBuilder<OrdersContext>()
            .UseInMemoryDatabase("orders-domain-events")
            .Options;
        using var context = new OrdersContext(options);

        context.Orders.Add(OrderAggregate.Place(Guid.Parse("11111111-1111-1111-1111-111111111111"), "PO-1024"));
        context.SaveChanges();
        dispatcher.RaiseMany(context);

        context.Orders.Add(OrderAggregate.Place(Guid.Parse("22222222-2222-2222-2222-222222222222"), "PO-1025"));
        context.SaveChanges();
        await dispatcher.RaiseManyAsync(context);

        var published = dispatcher.Published.OfType<OrderPlaced>().Select(orderEvent => orderEvent.OrderNumber).ToArray();
        Assert.Equal(new[] { "PO-1024", "PO-1025" }, published);
        Assert.DoesNotContain(context.ChangeTracker.Entries<OrderAggregate>(), entry => entry.Entity.Events.Count > 0);
    }

    public sealed class OrdersContext : DbContext
    {
        public OrdersContext(DbContextOptions<OrdersContext> options) : base(options)
        {
        }

        public DbSet<OrderAggregate> Orders => Set<OrderAggregate>();

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id);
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
<div class="docfx-run-actions" data-example-id="4ef0c60eb7afab0eadf25927"><a href="~/run-actions/4ef0c60eb7afab0eadf25927/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4ef0c60eb7afab0eadf25927/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
