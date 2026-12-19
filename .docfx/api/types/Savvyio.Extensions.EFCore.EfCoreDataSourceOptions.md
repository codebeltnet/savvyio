---
uid: Savvyio.Extensions.EFCore.EfCoreDataSourceOptions
example:
- *content
---
`EfCoreDataSourceOptions` configures how `EfCoreDataSource` builds its `DbContext` model and provider. The example configures an in-memory provider with a required product name, inspects the built model, and confirms the provider, entity type, and required property.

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
    ContextConfigurator = builder => InMemoryDatabase.Use(builder, "catalog-options"),
    ModelConstructor = modelBuilder =>
    {
        modelBuilder.Entity<Product>().HasKey(product => product.Id);
        modelBuilder.Entity<Product>().Property(product => product.Name).IsRequired();
    }
};
using var source = new EfCoreDataSource(options);
var entityType = source.DbContext.Model.FindEntityType(typeof(Product));

var nameProperty = entityType!.FindProperty(nameof(Product.Name));
Console.WriteLine(Convert.ToString(source.DbContext.Database.ProviderName, CultureInfo.InvariantCulture));
Console.WriteLine(Convert.ToString(entityType.ClrType, CultureInfo.InvariantCulture));
Console.WriteLine(!(nameProperty!.IsNullable));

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
<div class="docfx-run-actions" data-example-id="c86d89887fcc984823c900ee"><a href="~/run-actions/c86d89887fcc984823c900ee/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c86d89887fcc984823c900ee/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
