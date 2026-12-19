---
uid: Savvyio.Extensions.DependencyInjection.EFCore.Domain.EfCoreAggregateRepository`3
example:
- *content
---
`EfCoreAggregateRepository<TEntity, TKey, TMarker>` registers a marked aggregate repository backed by an EF Core data source. The test resolves the marked repository, adds an order aggregate, saves the source, and asserts the stored aggregate.

```csharp
using System;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Domain;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio.Extensions.DependencyInjection.EFCore.Domain;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore.Domain;

public class EfCoreAggregateRepositoryTest
{
    [Fact]
    public async Task AddEfCoreAggregateRepository_ShouldPersistOrderAggregate()
    {
        var services = new ServiceCollection();
        services.AddEfCoreDataSource<OrderingMarker>(options =>
        {
            options.ContextConfigurator = builder => builder.UseInMemoryDatabase("di-aggregate-repository");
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

        Assert.NotNull(stored);
        Assert.Equal("PO-3002", stored!.OrderNumber);
    }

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
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="08dd5d4c7948fe64deb72b6d"><a href="~/run-actions/08dd5d4c7948fe64deb72b6d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/08dd5d4c7948fe64deb72b6d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
