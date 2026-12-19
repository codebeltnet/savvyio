---
uid: Savvyio.Extensions.DependencyInjection.EFCore.Domain.ServiceCollectionExtensions
example:
- *content
---
`AddEfCoreAggregateRepository` registers an aggregate repository together with the aggregate-aware EF Core data source. The example registers the dispatcher and repository, saves an order aggregate, and confirms both persistence and domain event publication.

```csharp
// Program.cs
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Reflection;
using System.Threading.Tasks;
using System;
using Cuemon.Threading;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Domain;
using Savvyio.Extensions.DependencyInjection.EFCore.Domain;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio.Extensions.EFCore;

var dispatcher = new RecordingDomainEventDispatcher();
var services = new ServiceCollection();
services.AddSingleton<IDomainEventDispatcher>(dispatcher);
services.AddEfCoreAggregateDataSource(options =>
{
    options.ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-aggregate-extensions");
    options.ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id);
});
services.AddEfCoreAggregateRepository<OrderAggregate, Guid>();
using var provider = services.BuildServiceProvider();
var repository = provider.GetRequiredService<IAggregateRepository<OrderAggregate, Guid>>();
var source = provider.GetRequiredService<IEfCoreDataSource>();
var id = Guid.Parse("55555555-5555-5555-5555-555555555555");
repository.Add(OrderAggregate.Place(id, "PO-3005"));
await source.SaveChangesAsync();

var stored = await source.Set<OrderAggregate>().FindAsync(id);

Console.WriteLine(Convert.ToString(stored!.OrderNumber, CultureInfo.InvariantCulture));
Console.WriteLine(string.Join(",", dispatcher.Published.OfType<OrderPlaced>().Select(orderEvent => orderEvent.OrderNumber).ToArray()));

public sealed class RecordingDomainEventDispatcher : IDomainEventDispatcher
{
    public List<IDomainEvent> Published { get; } = new();

    public void Raise(IDomainEvent request)
    {
        Published.Add(request);
    }

    public Task RaiseAsync(IDomainEvent request, Action<AsyncOptions> setup = null)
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
<div class="docfx-run-actions" data-example-id="25bf06f507eb0da225d97db9"><a href="~/run-actions/25bf06f507eb0da225d97db9/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/25bf06f507eb0da225d97db9/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
