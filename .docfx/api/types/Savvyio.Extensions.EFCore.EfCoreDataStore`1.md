---
uid: Savvyio.Extensions.EFCore.EfCoreDataStore`1
example:
- *content
---
`EfCoreDataStore<T>` provides EF Core-backed create, read, update, and delete operations for an entity type. The example uses a store subclass with a featured-product query, creates two products with `CreateAsync`, and confirms the filtered result of `FindAllAsync`.

```csharp
// Program.cs
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Reflection;
using System.Threading.Tasks;
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Savvyio.Extensions.EFCore;
using Savvyio;

var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "catalog-store"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
};
using var source = new CatalogDataSource(options);
var store = new CatalogDataStore(source);
await store.CreateAsync(new Product(Guid.Parse("11111111-1111-1111-1111-111111111111"), "Starter kit", true));
await store.CreateAsync(new Product(Guid.Parse("22222222-2222-2222-2222-222222222222"), "Desk lamp", false));

var featured = await store.FindFeaturedAsync();

Console.WriteLine(string.Join(",", featured.Select(product => product.Name).ToArray()));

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
<div class="docfx-run-actions" data-example-id="83c12106c481316f5be2b0c1"><a href="~/run-actions/83c12106c481316f5be2b0c1/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/83c12106c481316f5be2b0c1/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
