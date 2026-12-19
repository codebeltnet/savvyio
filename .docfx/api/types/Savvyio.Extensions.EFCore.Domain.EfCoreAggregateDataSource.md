---
uid: Savvyio.Extensions.EFCore.Domain.EfCoreAggregateDataSource
example:
- *content
---
`EfCoreAggregateDataSource` persists aggregate roots and dispatches their domain events when changes are saved. The example adds an order through `EfCoreAggregateRepository`, saves the source, and confirms the published event and the stored aggregate.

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
using Savvyio.Extensions.EFCore;

var dispatcher = new RecordingDomainEventDispatcher();
var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "orders-aggregates").EnableDetailedErrors(),
    ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id)
};
using var source = new OrderingDataSource(dispatcher, options);
var repository = new EfCoreAggregateRepository<OrderAggregate, Guid>(source);
var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
repository.Add(OrderAggregate.Place(id, "PO-2048"));
await source.SaveChangesAsync();

var stored = await source.Set<OrderAggregate>().FindAsync(id);

Console.WriteLine(string.Join(",", dispatcher.Published.OfType<OrderPlaced>().Select(orderEvent => orderEvent.OrderNumber).ToArray()));
Console.WriteLine(Convert.ToString(stored!.OrderNumber, CultureInfo.InvariantCulture));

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
<div class="docfx-run-actions" data-example-id="8801d1aab3caceb7eb813984"><a href="~/run-actions/8801d1aab3caceb7eb813984/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/8801d1aab3caceb7eb813984/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
