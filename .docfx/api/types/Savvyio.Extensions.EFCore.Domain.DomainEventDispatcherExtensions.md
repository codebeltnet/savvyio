---
uid: Savvyio.Extensions.EFCore.Domain.DomainEventDispatcherExtensions
example:
- *content
---
`DomainEventDispatcherExtensions.RaiseMany` and `RaiseManyAsync` extract the domain events accumulated on tracked `IAggregateRoot` entities and dispatch each event through `IDomainEventDispatcher`. The example uses an EF Core in-memory context, adds two orders, raises their events synchronously and asynchronously, and shows that the aggregate events are cleared after dispatch.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio.Domain;
using Savvyio.Extensions.EFCore.Domain;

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

Console.WriteLine($"Published={string.Join(",", dispatcher.Published.OfType<OrderPlaced>().Select(e => e.OrderNumber))}");
Console.WriteLine($"EventsCleared={!context.ChangeTracker.Entries<OrderAggregate>().Any(e => e.Entity.Events.Count > 0)}");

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
```
