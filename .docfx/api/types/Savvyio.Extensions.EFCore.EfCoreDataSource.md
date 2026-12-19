---
uid: Savvyio.Extensions.EFCore.EfCoreDataSource
example:
- *content
---
`EfCoreDataSource` exposes the configured `DbContext` and set operations to a consumer. The example creates a context-backed data source, adds and saves a product, and confirms the shared context and stored product.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Reflection;
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Savvyio.Extensions.EFCore;
using Savvyio;

var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "catalog"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
};
var id = Guid.Parse("11111111-1111-1111-1111-111111111111");
using var context = new CatalogDbContext(options);
using var dataSource = new CatalogDataSource(context);
dataSource.Products.Add(new Product(id, "Starter kit"));
await dataSource.SaveChangesAsync();

Console.WriteLine(ReferenceEquals(context, dataSource.DbContext));
Console.WriteLine("Count=" + dataSource.Products.Count());
Console.WriteLine(Convert.ToString(dataSource.Products.Single().Name, CultureInfo.InvariantCulture));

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

public static class InMemoryDatabase
{
    public static DbContextOptionsBuilder Use(DbContextOptionsBuilder builder, string databaseName)
    {
        var assembly = Assembly.Load("Microsoft.EntityFrameworkCore.InMemory");
        var extensionType = assembly.GetType("Microsoft.EntityFrameworkCore.InMemoryDbContextOptionsExtensions");
        var method = Array.Find(extensionType.GetMethods(), candidate =>
            candidate.Name == "UseInMemoryDatabase" &&
            candidate.GetParameters().Length == 3 &&
            candidate.GetParameters()[0].ParameterType == typeof(DbContextOptionsBuilder));
        return (DbContextOptionsBuilder)method.Invoke(null, new object[] { builder, databaseName, null });
    }
}

namespace Microsoft.EntityFrameworkCore.InMemory.Compatibility.Marker
{
    internal static class PackageReference
    {
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="a11e12c41096705518a1480b"><a href="~/run-actions/a11e12c41096705518a1480b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/a11e12c41096705518a1480b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
