---
uid: Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing.ServiceCollectionExtensions
example:
- *content
---
`AddEfCoreTracedAggregateRepository` wires a traced aggregate repository and its data source into dependency injection. The example registers the services, stores an order timeline through the resolved repository, loads it by ID, and confirms the restored state.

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
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.Text.Json;
using Savvyio.Handlers;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddEfCoreDataSource(options =>
{
    options.ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-traced-extensions");
    options.ModelConstructor = modelBuilder => modelBuilder.AddEventSourcing<OrderTimeline, Guid>();
});
services.AddEfCoreTracedAggregateRepository<OrderTimeline, Guid>();
using var provider = services.BuildServiceProvider();
var repository = provider.GetRequiredService<ITracedAggregateRepository<OrderTimeline, Guid>>();
var source = provider.GetRequiredService<IEfCoreDataSource>();
var id = Guid.Parse("44444444-4444-4444-4444-444444444444");
repository.Add(new OrderTimeline(id, "PO-3004"));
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
<div class="docfx-run-actions" data-example-id="a559e9a27a2de167612c175b"><a href="~/run-actions/a559e9a27a2de167612c175b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/a559e9a27a2de167612c175b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
