---
uid: Savvyio.Extensions.EFCore.Domain.DomainEventDispatcherExtensions
example:
- *content
---
`RaiseMany` and `RaiseManyAsync` dispatch the pending domain events of tracked aggregates in an EF Core context. The example places two orders, raises the events synchronously and asynchronously, and confirms both published events and cleared aggregate event buffers.

```csharp
// Program.cs
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Reflection;
using System.Threading.Tasks;
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Savvyio.Domain;
using Savvyio.Extensions.EFCore.Domain;

var dispatcher = new RecordingDomainEventDispatcher();
var optionsBuilder = new DbContextOptionsBuilder<OrdersContext>();
InMemoryDatabase.Use(optionsBuilder, "orders-domain-events");
var options = optionsBuilder.Options;
using var context = new OrdersContext(options);

context.Orders.Add(OrderAggregate.Place(Guid.Parse("11111111-1111-1111-1111-111111111111"), "PO-1024"));
context.SaveChanges();
dispatcher.RaiseMany(context);

context.Orders.Add(OrderAggregate.Place(Guid.Parse("22222222-2222-2222-2222-222222222222"), "PO-1025"));
context.SaveChanges();
await dispatcher.RaiseManyAsync(context);

var published = dispatcher.Published.OfType<OrderPlaced>().Select(orderEvent => orderEvent.OrderNumber).ToArray();
Console.WriteLine(string.Join(",", published));
Console.WriteLine(!context.ChangeTracker.Entries<OrderAggregate>().Any(entry => entry.Entity.Events.Count > 0));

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

public static class InMemoryDatabase
{
    public static DbContextOptionsBuilder Use(DbContextOptionsBuilder builder, string databaseName)
    {
        var assembly = Assembly.Load("Microsoft.EntityFrameworkCore.InMemory");
        var extensionType = assembly.GetType("Microsoft.EntityFrameworkCore.InMemoryDbContextOptionsExtensions");
        var method = Array.Find(extensionType.GetMethods(), candidate =>
            candidate.Name == "UseInMemoryDatabase" &&
            candidate.GetParameters().Length == 3 &&
            candidate.GetParameters()[0].ParameterType == typeof(DbContextOptionsBuilder));
        return (DbContextOptionsBuilder)method.Invoke(null, new object[] { builder, databaseName, null });
    }
}

namespace Microsoft.EntityFrameworkCore.InMemory.Compatibility.Marker
{
    internal static class PackageReference
    {
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1677e763e88781c196219535"><a href="~/run-actions/1677e763e88781c196219535/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1677e763e88781c196219535/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
