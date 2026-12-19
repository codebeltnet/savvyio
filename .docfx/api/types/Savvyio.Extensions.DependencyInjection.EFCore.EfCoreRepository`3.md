---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreRepository`3
example:
- *content
---
`EfCoreRepository<TEntity, TKey, TMarker>` registers a marked persistent repository over an EF Core data source. The test resolves the marked repository, adds a product, saves the source, loads the product by ID, and asserts its name.

```csharp
using System;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore;

public class EfCoreRepositoryTest
{
    [Fact]
    public async Task AddEfCoreRepository_ShouldResolveMarkedRepositoryAndPersistEntity()
    {
        var services = new ServiceCollection();
        services.AddEfCoreDataSource<CatalogMarker>(options =>
        {
            options.ContextConfigurator = builder => builder.UseInMemoryDatabase("di-repository");
            options.ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id);
        });
        services.AddEfCoreRepository<Product, Guid, CatalogMarker>();
        using var provider = services.BuildServiceProvider();
        var repository = provider.GetRequiredService<Savvyio.Extensions.DependencyInjection.Domain.IPersistentRepository<Product, Guid, CatalogMarker>>();
        var source = provider.GetRequiredService<IEfCoreDataSource<CatalogMarker>>();
        var id = Guid.Parse("99999999-9999-9999-9999-999999999999");
        repository.Add(new Product(id, "Starter kit"));
        await source.SaveChangesAsync();

        var stored = await repository.GetByIdAsync(id);

        Assert.NotNull(stored);
        Assert.Equal("Starter kit", stored!.Name);
    }

    public sealed class CatalogMarker
    {
    }

    public sealed class Product : IIdentity<Guid>
    {
        private Product()
        {
        }

        public Product(Guid id, string name)
        {
            Id = id;
            Name = name;
        }

        public Guid Id { get; private set; }

        public string Name { get; private set; } = string.Empty;
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1ee06c286def515ac1319e39"><a href="~/run-actions/1ee06c286def515ac1319e39/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1ee06c286def515ac1319e39/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
