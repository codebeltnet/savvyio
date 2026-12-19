---
uid: Savvyio.Extensions.EFCore.EfCoreDataSource
example:
- *content
---
`EfCoreDataSource` exposes the configured `DbContext` and set operations to a consumer. The test creates a context-backed data source, adds and saves a product, and asserts the shared context and stored product.

```csharp
using System;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.EFCore;
using Xunit;

namespace Savvyio.Extensions.EFCore;

public class EfCoreDataSourceTest
{
    [Fact]
    public async Task SaveChangesAsync_ShouldPersistEntityThroughConfiguredDbContext()
    {
        var options = new EfCoreDataSourceOptions
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog"),
            ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
        };
        var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
        using var context = new CatalogDbContext(options);
        using var dataSource = new CatalogDataSource(context);
        dataSource.Products.Add(new Product(id, "Starter kit"));
        await dataSource.SaveChangesAsync();

        Assert.Same(context, dataSource.DbContext);
        Assert.Single(dataSource.Products);
        Assert.Equal("Starter kit", dataSource.Products.Single().Name);
    }

    public sealed class CatalogDataSource : EfCoreDataSource
    {
        public CatalogDataSource(DbContext dbContext) : base(dbContext)
        {
        }

        public DbSet<Product> Products => Set<Product>();
    }

    public sealed class CatalogDbContext : EfCoreDbContext
    {
        public CatalogDbContext(EfCoreDataSourceOptions options) : base(options)
        {
        }

        public DbSet<Product> Products => Set<Product>();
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
<div class="docfx-run-actions" data-example-id="04516f8cc0b015501d0f6465"><a href="~/run-actions/04516f8cc0b015501d0f6465/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/04516f8cc0b015501d0f6465/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
