---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreDataStore`2
example:
- *content
---
`EfCoreDataStore<T, TMarker>` registers a marked EF Core data store for create, read, update, and delete operations. The example resolves the marked store, creates a product, reads it by ID, and confirms the stored name.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System.Reflection;
using System.Threading.Tasks;
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory.Compatibility;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio.Extensions.EFCore;
using Savvyio;

var services = new ServiceCollection();
services.AddEfCoreDataSource<CatalogMarker>(options =>
{
    options.ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-data-store");
    options.ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id);
});
services.AddEfCoreDataStore<Product, CatalogMarker>();
using var provider = services.BuildServiceProvider();
var store = provider.GetRequiredService<Savvyio.Extensions.DependencyInjection.Data.IPersistentDataStore<Product, EfCoreQueryOptions<Product>, CatalogMarker>>();
var id = Guid.Parse("77777777-7777-7777-7777-777777777777");
await store.CreateAsync(new Product(id, "Starter kit"));

var found = await store.GetByIdAsync(id);

Console.WriteLine(Convert.ToString(found!.Name, CultureInfo.InvariantCulture));

public sealed class CatalogMarker
{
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
<div class="docfx-run-actions" data-example-id="85376c644bb5018b5f8cf9db"><a href="~/run-actions/85376c644bb5018b5f8cf9db/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/85376c644bb5018b5f8cf9db/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
