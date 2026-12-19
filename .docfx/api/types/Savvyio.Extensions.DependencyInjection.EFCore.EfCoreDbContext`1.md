---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreDbContext`1
example:
- *content
---
`EfCoreDbContext<TMarker>` is the marker-specific EF Core context base for a Savvy I/O data source. The example derives an orders context, adds and saves an order, and confirms the stored order number.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Reflection;
using System.Threading.Tasks;
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio;

var id = Guid.Parse("88888888-8888-8888-8888-888888888888");
var options = new EfCoreDataSourceOptions<OrdersMarker>
{
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-marker-context"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<OrderRecord>().HasKey(order => order.Id)
};
using var context = new OrdersDbContext(options);
context.Orders.Add(new OrderRecord(id, "PO-4001"));
await context.SaveChangesAsync();

var stored = context.Orders.Single();

Console.WriteLine(Convert.ToString(stored.OrderNumber, CultureInfo.InvariantCulture));

public sealed class OrdersDbContext : EfCoreDbContext<OrdersMarker>
{
    public OrdersDbContext(EfCoreDataSourceOptions<OrdersMarker> options) : base(options)
    {
    }

    public DbSet<OrderRecord> Orders => Set<OrderRecord>();
}

public sealed class OrdersMarker
{
}

public sealed class OrderRecord : IIdentity<Guid>
{
    private OrderRecord()
    {
    }

    public OrderRecord(Guid id, string orderNumber)
    {
        Id = id;
        OrderNumber = orderNumber;
    }

    public Guid Id { get; private set; }

    public string OrderNumber { get; private set; } = string.Empty;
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
<div class="docfx-run-actions" data-example-id="1a6fa7f28e77ea77d23ccb7b"><a href="~/run-actions/1a6fa7f28e77ea77d23ccb7b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1a6fa7f28e77ea77d23ccb7b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
