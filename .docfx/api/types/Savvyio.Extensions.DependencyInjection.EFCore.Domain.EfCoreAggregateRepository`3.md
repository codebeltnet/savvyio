---
uid: Savvyio.Extensions.DependencyInjection.EFCore.Domain.EfCoreAggregateRepository`3
example:
- *content
---
`EfCoreAggregateRepository<TEntity, TKey, TMarker>` registers a marked aggregate repository backed by an EF Core data source. The example resolves the marked repository, adds an order aggregate, saves the source, and confirms the stored aggregate.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Reflection;
using System.Threading.Tasks;
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Domain;
using Savvyio.Extensions.DependencyInjection.EFCore.Domain;
using Savvyio.Extensions.DependencyInjection.EFCore;

var services = new ServiceCollection();
services.AddEfCoreDataSource<OrderingMarker>(options =>
{
    options.ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-aggregate-repository");
    options.ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id);
});
services.AddEfCoreAggregateRepository<OrderAggregate, Guid, OrderingMarker>();
using var provider = services.BuildServiceProvider();
var repository = provider.GetRequiredService<Savvyio.Extensions.DependencyInjection.Domain.IAggregateRepository<OrderAggregate, Guid, OrderingMarker>>();
var source = provider.GetRequiredService<IEfCoreDataSource<OrderingMarker>>();
var id = Guid.Parse("22222222-2222-2222-2222-222222222222");
repository.Add(OrderAggregate.Place(id, "PO-3002"));
await source.SaveChangesAsync();

var stored = await source.Set<OrderAggregate>().FindAsync(id);

Console.WriteLine(Convert.ToString(stored!.OrderNumber, CultureInfo.InvariantCulture));

public sealed class OrderingMarker
{
}

public sealed class OrderAggregate : Aggregate<Guid, IDomainEvent>, IAggregateRoot<IDomainEvent, Guid>
{
    private OrderAggregate()
    {
    }

    private OrderAggregate(Guid id, string orderNumber) : base(id)
    {
        OrderNumber = orderNumber;
    }

    public string OrderNumber { get; private set; } = string.Empty;

    public static OrderAggregate Place(Guid id, string orderNumber)
    {
        return new OrderAggregate(id, orderNumber);
    }
}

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
<div class="docfx-run-actions" data-example-id="08dd5d4c7948fe64deb72b6d"><a href="~/run-actions/08dd5d4c7948fe64deb72b6d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/08dd5d4c7948fe64deb72b6d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
