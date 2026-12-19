---
uid: Savvyio.Extensions.EFCore.EfCoreRepository`2
example:
- *content
---
`EfCoreRepository<T, TKey>` provides aggregate-style persistence over an EF Core data source with custom queries. The test adds a featured and a standard product, queries with the repository predicate, and asserts only the featured product is returned.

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

public class EfCoreRepositoryTest
{
    [Fact]
    public async Task FindAllAsync_ShouldReturnMatchingEntities()
    {
        var options = new EfCoreDataSourceOptions
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog-featured"),
            ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
        };
        using var source = new CatalogDataSource(options);
        var repository = new CatalogRepository(source);
        repository.Add(new Product(Guid.Parse("11111111-1111-1111-1111-111111111111"), "Starter kit", true));
        repository.Add(new Product(Guid.Parse("22222222-2222-2222-2222-222222222222"), "Desk lamp", false));
        await source.SaveChangesAsync();

        var featured = await repository.FindFeaturedAsync();

        Assert.Equal(new[] { "Starter kit" }, featured.Select(product => product.Name).ToArray());
    }

    public sealed class CatalogDataSource : EfCoreDataSource
    {
        public CatalogDataSource(EfCoreDataSourceOptions options) : base(options)
        {
        }
    }

    public sealed class CatalogRepository : EfCoreRepository<Product, Guid>
    {
        public CatalogRepository(IEfCoreDataSource source) : base(source)
        {
        }

        public Task<IEnumerable<Product>> FindFeaturedAsync()
        {
            return FindAllAsync(product => product.IsFeatured);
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
<div class="docfx-run-actions" data-example-id="76b674f9f00ba7b49dce5016"><a href="~/run-actions/76b674f9f00ba7b49dce5016/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/76b674f9f00ba7b49dce5016/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
