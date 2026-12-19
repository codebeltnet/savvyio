---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreDataSource`1
example:
- *content
---
`EfCoreDataSource<TMarker>` is resolved through its marker interface from dependency injection. The example registers the marked source, stores a product through its entity set, saves changes, and confirms the persisted product.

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
    options.ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-source-persistence");
    options.ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id);
});
using var provider = services.BuildServiceProvider();
var source = provider.GetRequiredService<IEfCoreDataSource<CatalogMarker>>();
var id = Guid.Parse("66666666-6666-6666-6666-666666666666");
source.Set<Product>().Add(new Product(id, "Starter kit"));
await source.SaveChangesAsync();

var stored = source.Set<Product>().Single();

Console.WriteLine(Convert.ToString(stored.Name, CultureInfo.InvariantCulture));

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
<div class="docfx-run-actions" data-example-id="f24030ef28a99ebe86c9d3ff"><a href="~/run-actions/f24030ef28a99ebe86c9d3ff/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f24030ef28a99ebe86c9d3ff/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
