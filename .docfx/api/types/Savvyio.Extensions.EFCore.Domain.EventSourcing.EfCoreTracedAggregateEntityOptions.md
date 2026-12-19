---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.EfCoreTracedAggregateEntityOptions
example:
- *content
---
`EfCoreTracedAggregateEntityOptions` customizes the table and column names used by event-sourcing entities. The example configures every option in `OnModelCreating`, builds the EF Core model, and confirms the applied table and column names.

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
using Savvyio.Handlers;

var optionsBuilder = new DbContextOptionsBuilder<EventStoreContext>();
InMemoryDatabase.Use(optionsBuilder, "orders-event-store-schema");
var options = optionsBuilder.Options;
using var context = new EventStoreContext(options);
_ = context.Model;

var configured = context.EventOptions;

Console.WriteLine(Convert.ToString(configured!.TableName, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(configured.CompositePrimaryKeyIdColumnName, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(configured.CompositePrimaryKeyVersionColumnName, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(configured.TimestampColumnName, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(configured.TypeColumnName, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(configured.PayloadColumnName, CultureInfo.InvariantCulture));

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
<div class="docfx-run-actions" data-example-id="874ae5793ec298872f4bd6d8"><a href="~/run-actions/874ae5793ec298872f4bd6d8/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/874ae5793ec298872f4bd6d8/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
