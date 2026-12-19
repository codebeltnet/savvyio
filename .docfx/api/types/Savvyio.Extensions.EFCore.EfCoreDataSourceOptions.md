---
uid: Savvyio.Extensions.EFCore.EfCoreDataSourceOptions
example:
- *content
---
`EfCoreDataSourceOptions` configures the `DbContext` through `ContextConfigurator` and `ModelConstructor` delegates. The example uses an in-memory provider, marks the product name as required in the model, builds the model through `EfCoreDataSource`, and prints the resolved provider, entity name, and required flag.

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
    ContextConfigurator = builder => builder.UseInMemoryDatabase("catalog-options"),
    ModelConstructor = modelBuilder =>
    {
        modelBuilder.Entity<Product>().HasKey(product => product.Id);
        modelBuilder.Entity<Product>().Property(product => product.Name).IsRequired();
    }
};
using var source = new EfCoreDataSource(options);
var entityType = source.DbContext.Model.FindEntityType(typeof(Product))!;
var nameProperty = entityType.FindProperty(nameof(Product.Name))!;

Console.WriteLine($"Provider={source.DbContext.Database.ProviderName}");
Console.WriteLine($"Entity={entityType.ClrType.Name}");
Console.WriteLine($"NameRequired={!nameProperty.IsNullable}");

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
