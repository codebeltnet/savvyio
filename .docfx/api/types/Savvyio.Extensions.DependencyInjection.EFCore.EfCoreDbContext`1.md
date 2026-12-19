---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreDbContext`1
example:
- *content
---
`EfCoreDbContext<TMarker>` is the marker-specific EF Core context base for a Savvy I/O data source. The test derives an orders context, adds and saves an order, and asserts the stored order number.

```csharp
using System;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore;

public class EfCoreDbContextTest
{
    [Fact]
    public async Task OrdersDbContext_ShouldPersistOrderUsingMarkerOptions()
    {
        var id = Guid.Parse("88888888-8888-8888-8888-888888888888");
        var options = new EfCoreDataSourceOptions<OrdersMarker>
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("di-marker-context"),
            ModelConstructor = modelBuilder => modelBuilder.Entity<OrderRecord>().HasKey(order => order.Id)
        };
        using var context = new OrdersDbContext(options);
        context.Orders.Add(new OrderRecord(id, "PO-4001"));
        await context.SaveChangesAsync();

        var stored = context.Orders.Single();

        Assert.Equal("PO-4001", stored.OrderNumber);
    }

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
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1a6fa7f28e77ea77d23ccb7b"><a href="~/run-actions/1a6fa7f28e77ea77d23ccb7b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1a6fa7f28e77ea77d23ccb7b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
