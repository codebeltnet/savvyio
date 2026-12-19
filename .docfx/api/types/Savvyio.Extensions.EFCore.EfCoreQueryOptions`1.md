---
uid: Savvyio.Extensions.EFCore.EfCoreQueryOptions`1
example:
- *content
---
`EfCoreQueryOptions<T>` carries the predicate used by `EfCoreDataStore<T>` read operations. The example creates query options with an active-product predicate, applies it through `FindAllAsync`, and confirms that only the active product is returned.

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

var query = new EfCoreQueryOptions<Product>
{
    Predicate = product => product.IsActive
};
var options = new EfCoreDataSourceOptions
{
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "catalog-query"),
    ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id)
};
using var source = new CatalogDataSource(options);
var store = new EfCoreDataStore<Product>(source);
await store.CreateAsync(new Product(Guid.Parse("11111111-1111-1111-1111-111111111111"), "Starter kit", true));
await store.CreateAsync(new Product(Guid.Parse("22222222-2222-2222-2222-222222222222"), "Desk lamp", false));

var active = await store.FindAllAsync(o => o.Predicate = query.Predicate);

Console.WriteLine(string.Join(",", active.Select(product => product.Name).ToArray()));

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
<div class="docfx-run-actions" data-example-id="3f50c13b6f4735732c4c4a5d"><a href="~/run-actions/3f50c13b6f4735732c4c4a5d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3f50c13b6f4735732c4c4a5d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
