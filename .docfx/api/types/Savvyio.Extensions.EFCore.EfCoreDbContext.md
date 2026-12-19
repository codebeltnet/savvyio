---
uid: Savvyio.Extensions.EFCore.EfCoreDbContext
example:
- *content
---
`EfCoreDbContext` is the Savvy I/O base context that accepts `EfCoreDataSourceOptions` for provider configuration and model customization. The example subclasses `EfCoreDbContext` with a product `DbSet`, adds and saves a product with an in-memory provider, and reads it back.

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
    ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog-context"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
};
using var context = new CatalogDbContext(options);
context.Products.Add(new Product(Guid.Parse("11111111-1111-1111-1111-111111111111"), "Starter kit"));
await context.SaveChangesAsync();

var stored = context.Products.Single();

Console.WriteLine("ContextCreated=True");
Console.WriteLine($"Products={context.Products.Count()}");
Console.WriteLine($"Stored={stored.Name}");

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
```
