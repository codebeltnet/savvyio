---
uid: Savvyio.Extensions.DependencyInjection.EFCore.Domain.ServiceCollectionExtensions
example:
- *content
---
`AddEfCoreAggregateRepository` registers an aggregate repository together with the aggregate-aware EF Core data source. The test registers the dispatcher and repository, saves an order aggregate, and asserts both persistence and domain event publication.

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
using Savvyio.Extensions.EFCore;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore.Domain;

public class ServiceCollectionExtensionsTest
{
    [Fact]
    public async Task AddEfCoreAggregateRepository_ShouldSaveAggregateAndPublishDomainEvent()
    {
        var dispatcher = new RecordingDomainEventDispatcher();
        var services = new ServiceCollection();
        services.AddSingleton<IDomainEventDispatcher>(dispatcher);
        services.AddEfCoreAggregateDataSource(options =>
        {
            options.ContextConfigurator = builder => builder.UseInMemoryDatabase("di-aggregate-extensions");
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

        Assert.NotNull(stored);
        Assert.Equal("PO-3005", stored!.OrderNumber);
        Assert.Equal(new[] { "PO-3005" }, dispatcher.Published.OfType<OrderPlaced>().Select(orderEvent => orderEvent.OrderNumber).ToArray());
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
<div class="docfx-run-actions" data-example-id="cd3bea2f9bcd0f7c2cad03ae"><a href="~/run-actions/cd3bea2f9bcd0f7c2cad03ae/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/cd3bea2f9bcd0f7c2cad03ae/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
