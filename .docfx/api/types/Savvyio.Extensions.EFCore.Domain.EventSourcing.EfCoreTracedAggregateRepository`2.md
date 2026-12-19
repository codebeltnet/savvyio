---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateRepository`2
example:
- *content
---
`EfCoreTracedAggregateRepository<T, TKey>` stores traced aggregate events in EF Core and rehydrates the aggregate with a marshaller. The example adds an order timeline, saves it, loads it with `GetByIdAsync`, and confirms the restored order number and version.

```csharp
// Program.cs
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Reflection;
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.Text.Json;
using Savvyio.Handlers;

var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "orders-event-sourcing"),
    ModelConstructor = modelBuilder => modelBuilder.AddEventSourcing<OrderTimeline, Guid>()
};
using var source = new EfCoreDataSource(options);
var repository = new EfCoreTracedAggregateRepository<OrderTimeline, Guid>(source, new JsonMarshaller());
repository.Add(new OrderTimeline(id, "PO-8001"));
await source.SaveChangesAsync();

var loaded = await repository.GetByIdAsync(id);

Console.WriteLine(Convert.ToString(loaded!.OrderNumber, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(loaded.Version, CultureInfo.InvariantCulture));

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
<div class="docfx-run-actions" data-example-id="57d3121dfbeefb46e0a0fa3e"><a href="~/run-actions/57d3121dfbeefb46e0a0fa3e/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/57d3121dfbeefb46e0a0fa3e/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
