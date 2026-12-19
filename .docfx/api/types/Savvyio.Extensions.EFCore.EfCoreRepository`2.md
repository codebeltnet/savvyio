---
uid: Savvyio.Extensions.EFCore.EfCoreRepository`2
example:
- *content
---
`EfCoreRepository<TEntity, TKey>` is the EF Core repository base class for entities with an identifier. The example subclasses it with a featured-product query, adds two products through the repository, saves them through the data source using an in-memory provider, and prints the matching featured product.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.EFCore;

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

Console.WriteLine($"Featured={string.Join(",", featured.Select(product => product.Name))}");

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
```
