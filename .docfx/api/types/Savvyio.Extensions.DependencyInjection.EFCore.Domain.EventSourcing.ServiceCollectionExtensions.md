---
uid: Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing.ServiceCollectionExtensions
example:
- *content
---
`AddEfCoreTracedAggregateRepository` wires a traced aggregate repository and its data source into dependency injection. The test registers the services, stores an order timeline through the resolved repository, loads it by ID, and asserts the restored state.

```csharp
using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.EFCore;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.Text.Json;
using Savvyio.Handlers;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing;

public class ServiceCollectionExtensionsTest
{
    [Fact]
    public async Task AddEfCoreTracedAggregateRepository_ShouldStoreAndLoadTracedAggregate()
    {
        var services = new ServiceCollection();
        services.AddMarshaller<JsonMarshaller>();
        services.AddEfCoreDataSource(options =>
        {
            options.ContextConfigurator = builder => builder.UseInMemoryDatabase("di-traced-extensions");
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

        Assert.NotNull(loaded);
        Assert.Equal("PO-3004", loaded!.OrderNumber);
        Assert.Equal(1L, loaded.Version);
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
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="51536b57f1be8279ffb0bd96"><a href="~/run-actions/51536b57f1be8279ffb0bd96/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/51536b57f1be8279ffb0bd96/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
