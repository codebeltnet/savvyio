---
uid: Savvyio.Extensions.EFCore.EfCoreDataSource
example:
- *content
---
`EfCoreDataSource` wraps a `DbContext` and exposes `Set<TEntity>` together with `SaveChangesAsync` for repository operations. The example subclasses `EfCoreDataSource` with a dedicated context, adds a product, saves it through the data source, and prints the context type and stored product.

```csharp
// Program.cs
using System;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.EFCore;

var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
};
var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
using var dataSource = new CatalogDataSource(new CatalogDbContext(options));
dataSource.Products.Add(new Product(id, "Starter kit"));
await dataSource.SaveChangesAsync();

Console.WriteLine($"Context={dataSource.DbContext.GetType().Name}");
Console.WriteLine($"Products={dataSource.Products.Count()}");
Console.WriteLine($"Stored={dataSource.Products.Single().Name}");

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
```
