---
uid: Savvyio.Extensions.EFCore.EfCoreQueryOptions`1
example:
- *content
---
`EfCoreQueryOptions<T>` carries the predicate used by `EfCoreDataStore<T>` read operations. The test creates query options with an active-product predicate, applies it through `FindAllAsync`, and asserts that only the active product is returned.

```csharp
using System;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.EFCore;
using Xunit;

namespace Savvyio.Extensions.EFCore;

public class EfCoreQueryOptionsTest
{
    [Fact]
    public async Task Predicate_ShouldFilterEntitiesReturnedByFindAllAsync()
    {
        var query = new EfCoreQueryOptions<Product>
        {
            Predicate = product => product.IsActive
        };
        var options = new EfCoreDataSourceOptions
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog-query"),
            ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
        };
        using var source = new CatalogDataSource(options);
        var store = new EfCoreDataStore<Product>(source);
        await store.CreateAsync(new Product(Guid.Parse("11111111-1111-1111-1111-111111111111"), "Starter kit", true));
        await store.CreateAsync(new Product(Guid.Parse("22222222-2222-2222-2222-222222222222"), "Desk lamp", false));

        var active = await store.FindAllAsync(o => o.Predicate = query.Predicate);

        Assert.NotNull(query.Predicate);
        Assert.Equal(new[] { "Starter kit" }, active.Select(product => product.Name).ToArray());
    }

    public sealed class CatalogDataSource : EfCoreDataSource
    {
        public CatalogDataSource(EfCoreDataSourceOptions options) : base(options)
        {
        }
    }

    public sealed class Product : IIdentity<Guid>
    {
        private Product()
        {
        }

        public Product(Guid id, string name, bool isActive)
        {
            Id = id;
            Name = name;
            IsActive = isActive;
        }

        public Guid Id { get; private set; }

        public string Name { get; private set; } = string.Empty;

        public bool IsActive { get; private set; }
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="3f50c13b6f4735732c4c4a5d"><a href="~/run-actions/3f50c13b6f4735732c4c4a5d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3f50c13b6f4735732c4c4a5d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
