---
uid: Savvyio.Extensions.DependencyInjection.EFCore.ServiceCollectionExtensions
example:
- *content
---
`AddEfCoreDataSource`, `AddEfCoreDataStore`, and `AddEfCoreRepository` register the EF Core services for a shared context. The example registers all three, adds a product through the repository, saves the source, and confirms the store and repository can read it.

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
using Savvyio.Data;
using Savvyio.Domain;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Savvyio.Extensions.EFCore;
using Savvyio;

var services = new ServiceCollection();
services.AddEfCoreDataSource(options =>
{
    options.ContextConfigurator = builder => InMemoryDatabase.Use(builder, "di-efcore-extensions");
    options.ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id);
});
services.AddEfCoreDataStore<Product>();
services.AddEfCoreRepository<Product, Guid>();
using var provider = services.BuildServiceProvider();
var source = provider.GetRequiredService<IEfCoreDataSource>();
var store = provider.GetRequiredService<IPersistentDataStore<Product, EfCoreQueryOptions<Product>>>();
var repository = provider.GetRequiredService<IPersistentRepository<Product, Guid>>();
var id = Guid.Parse("AAAAAAAA-AAAA-AAAA-AAAA-AAAAAAAAAAAA");
repository.Add(new Product(id, "Starter kit"));
await source.SaveChangesAsync();

var fromStore = await store.GetByIdAsync(id);
var fromRepository = await repository.GetByIdAsync(id);

Console.WriteLine(Convert.ToString(fromStore!.Name, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(fromRepository!.Name, CultureInfo.InvariantCulture));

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
<div class="docfx-run-actions" data-example-id="b026629c570a3c5f328ba896"><a href="~/run-actions/b026629c570a3c5f328ba896/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/b026629c570a3c5f328ba896/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
