---
uid: Savvyio.Extensions.EFCore.EfCoreDataStore`1
example:
- *content
---
`EfCoreDataStore<T>` provides EF Core-backed create, read, update, and delete operations for an entity type. The test uses a store subclass with a featured-product query, creates two products with `CreateAsync`, and asserts the filtered result of `FindAllAsync`.

```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.EFCore;
using Xunit;

namespace Savvyio.Extensions.EFCore;

public class EfCoreDataStoreTest
{
    [Fact]
    public async Task FindAllAsync_ShouldFilterEntitiesByPredicate()
    {
        var options = new EfCoreDataSourceOptions
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog-store"),
            ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
        };
        using var source = new CatalogDataSource(options);
        var store = new CatalogDataStore(source);
        await store.CreateAsync(new Product(Guid.Parse("11111111-1111-1111-1111-111111111111"), "Starter kit", true));
        await store.CreateAsync(new Product(Guid.Parse("22222222-2222-2222-2222-222222222222"), "Desk lamp", false));

        var featured = await store.FindFeaturedAsync();

        Assert.Equal(new[] { "Starter kit" }, featured.Select(product => product.Name).ToArray());
    }

    public sealed class CatalogDataSource : EfCoreDataSource
    {
        public CatalogDataSource(EfCoreDataSourceOptions options) : base(options)
        {
        }
    }

    public sealed class CatalogDataStore : EfCoreDataStore<Product>
    {
        public CatalogDataStore(IEfCoreDataSource source) : base(source)
        {
        }

        public Task<IEnumerable<Product>> FindFeaturedAsync()
        {
            return FindAllAsync(options => options.Predicate = product => product.IsFeatured);
        }
    }

    public sealed class Product : IIdentity<Guid>
    {
        private Product()
        {
        }

        public Product(Guid id, string name, bool isFeatured)
        {
            Id = id;
            Name = name;
            IsFeatured = isFeatured;
        }

        public Guid Id { get; private set; }

        public string Name { get; private set; } = string.Empty;

        public bool IsFeatured { get; private set; }
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="83c12106c481316f5be2b0c1"><a href="~/run-actions/83c12106c481316f5be2b0c1/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/83c12106c481316f5be2b0c1/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
