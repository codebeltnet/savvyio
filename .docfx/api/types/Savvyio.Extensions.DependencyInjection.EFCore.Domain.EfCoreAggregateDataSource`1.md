---
uid: Savvyio.Extensions.DependencyInjection.EFCore.Domain.EfCoreAggregateDataSource`1
example:
- *content
---
`EfCoreAggregateDataSource<TMarker>` registers an aggregate-aware EF Core data source that dispatches domain events when changes are saved. The test resolves the marked source, adds an order aggregate, saves it, and asserts the stored aggregate and the published event.

```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Cuemon.Threading;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Domain;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio.Extensions.DependencyInjection.EFCore.Domain;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore.Domain;

public class EfCoreAggregateDataSourceTest
{
    [Fact]
    public async Task AddEfCoreAggregateDataSource_ShouldPersistAggregateAndDispatchDomainEvent()
    {
        var dispatcher = new RecordingDomainEventDispatcher();
        var services = new ServiceCollection();
        services.AddSingleton<IDomainEventDispatcher>(dispatcher);
        services.AddEfCoreAggregateDataSource<OrderingMarker>(options =>
        {
            options.ContextConfigurator = builder => builder.UseInMemoryDatabase("di-aggregate-source");
            options.ModelConstructor = modelBuilder => modelBuilder.Entity<OrderAggregate>().HasKey(order => order.Id);
        });
        using var provider = services.BuildServiceProvider();
        var source = provider.GetRequiredService<IEfCoreDataSource<OrderingMarker>>();
        var repository = new Savvyio.Extensions.EFCore.Domain.EfCoreAggregateRepository<OrderAggregate, Guid>(source);
        var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
        repository.Add(OrderAggregate.Place(id, "PO-3001"));
        await source.SaveChangesAsync();

        var stored = await source.Set<OrderAggregate>().FindAsync(id);

        Assert.NotNull(stored);
        Assert.Equal("PO-3001", stored!.OrderNumber);
        Assert.Equal(new[] { "PO-3001" }, dispatcher.Published.OfType<OrderPlaced>().Select(orderEvent => orderEvent.OrderNumber).ToArray());
    }

    public sealed class OrderingMarker
    {
    }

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
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="08070e9bc06bcbaa5dccc158"><a href="~/run-actions/08070e9bc06bcbaa5dccc158/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/08070e9bc06bcbaa5dccc158/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
