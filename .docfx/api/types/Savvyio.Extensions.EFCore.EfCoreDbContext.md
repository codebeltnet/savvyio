---
uid: Savvyio.Extensions.EFCore.EfCoreDbContext
example:
- *content
---
`EfCoreDbContext` builds a Savvy I/O EF Core context from `EfCoreDataSourceOptions`. The test derives a catalog context, adds and saves a product, and asserts the stored product count and name.

```csharp
using System;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.EFCore;
using Xunit;

namespace Savvyio.Extensions.EFCore;

public class EfCoreDbContextTest
{
    [Fact]
    public async Task SaveChangesAsync_ShouldStoreProductInDatabase()
    {
        var options = new EfCoreDataSourceOptions
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog-context"),
            ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
        };
        using var context = new CatalogDbContext(options);
        context.Products.Add(new Product(Guid.Parse("11111111-1111-1111-1111-111111111111"), "Starter kit"));
        await context.SaveChangesAsync();

        var stored = context.Products.Single();

        Assert.Equal(1, context.Products.Count());
        Assert.Equal("Starter kit", stored.Name);
    }

    public sealed class CatalogDbContext : EfCoreDbContext
    {
        public CatalogDbContext(EfCoreDataSourceOptions options) : base(options)
        {
        }

        public DbSet<Product> Products => Set<Product>();

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);
            modelBuilder.Entity<Product>().HasKey(product => product.Id);
        }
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
<div class="docfx-run-actions" data-example-id="a52fb4db3cf7f7f6634d3853"><a href="~/run-actions/a52fb4db3cf7f7f6634d3853/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/a52fb4db3cf7f7f6634d3853/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
