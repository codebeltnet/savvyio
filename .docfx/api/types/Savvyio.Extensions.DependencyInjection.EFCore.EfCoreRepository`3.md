---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreRepository`3
example:
- *content
---
`EfCoreRepository<TEntity, TKey, TMarker>` registers a marked persistent repository over an EF Core data source. The example resolves the marked repository, adds a product, saves the source, loads the product by ID, and confirms its name.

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
using Savvyio;

var services = new ServiceCollection();
services.AddEfCoreDataSource<CatalogMarker>(options =>
{
    options.ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-repository");
    options.ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id);
});
services.AddEfCoreRepository<Product, Guid, CatalogMarker>();
using var provider = services.BuildServiceProvider();
var repository = provider.GetRequiredService<Savvyio.Extensions.DependencyInjection.Domain.IPersistentRepository<Product, Guid, CatalogMarker>>();
var source = provider.GetRequiredService<IEfCoreDataSource<CatalogMarker>>();
var id = Guid.Parse("99999999-9999-9999-9999-999999999999");
repository.Add(new Product(id, "Starter kit"));
await source.SaveChangesAsync();

var stored = await repository.GetByIdAsync(id);

Console.WriteLine(Convert.ToString(stored!.Name, CultureInfo.InvariantCulture));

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
<div class="docfx-run-actions" data-example-id="28cfbc40fe4cbb6c8661b94e"><a href="~/run-actions/28cfbc40fe4cbb6c8661b94e/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/28cfbc40fe4cbb6c8661b94e/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
