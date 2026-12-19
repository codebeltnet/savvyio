---
uid: Savvyio.Extensions.EFCore.Domain.EfCoreAggregateRepository`2
example:
- *content
---
`EfCoreAggregateRepository<T, TKey>` combines aggregate persistence with a caller-supplied query. The example adds priority and standard orders, runs the custom `FindAllAsync` query, and confirms that only the priority order is returned.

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

var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "orders-priority"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id)
};
using var source = new OrderingDataSource(options);
var repository = new OrderingRepository(source);
repository.Add(OrderAggregate.Place(Guid.Parse("11111111-1111-1111-1111-111111111111"), "PO-4096", true));
repository.Add(OrderAggregate.Place(Guid.Parse("22222222-2222-2222-2222-222222222222"), "PO-4097", false));
await source.SaveChangesAsync();

var priority = await repository.FindPriorityOrdersAsync();

Console.WriteLine(string.Join(",", priority.Select(order => order.OrderNumber).ToArray()));

public sealed class OrderingDataSource : EfCoreDataSource
{
    public OrderingDataSource(EfCoreDataSourceOptions options) : base(options)
    {
    }
}

public sealed class OrderingRepository : EfCoreAggregateRepository<OrderAggregate, Guid>
{
    public OrderingRepository(IEfCoreDataSource source) : base(source)
    {
    }

    public Task<IEnumerable<OrderAggregate>> FindPriorityOrdersAsync()
    {
        return FindAllAsync(order => order.IsPriority);
    }
}

public sealed class OrderAggregate : Aggregate<Guid, IDomainEvent>, IAggregateRoot<IDomainEvent, Guid>
{
    private OrderAggregate()
    {
    }

    private OrderAggregate(Guid id, string orderNumber, bool isPriority) : base(id)
    {
        OrderNumber = orderNumber;
        IsPriority = isPriority;
        AddEvent(new OrderPlaced(orderNumber));
    }

    public string OrderNumber { get; private set; } = string.Empty;

    public bool IsPriority { get; private set; }

    public static OrderAggregate Place(Guid id, string orderNumber, bool isPriority)
    {
        return new OrderAggregate(id, orderNumber, isPriority);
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
<div class="docfx-run-actions" data-example-id="6ca1a0edf5c6c74a06526eec"><a href="~/run-actions/6ca1a0edf5c6c74a06526eec/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/6ca1a0edf5c6c74a06526eec/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
