---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreDataSourceOptions`1
example:
- *content
---
`EfCoreDataSourceOptions<TMarker>` configures the EF Core context and model for a marked data source. The test sets an in-memory provider and required property, builds `EfCoreDbContext<TMarker>`, and asserts the provider, entity type, and required property.

```csharp
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore;

public class EfCoreDataSourceOptionsTest
{
    [Fact]
    public void ModelConstructor_ShouldConfigureModelForMarkedDbContext()
    {
        var options = new EfCoreDataSourceOptions<CatalogMarker>
        {
            ContextConfigurator = builder => builder.UseInMemoryDatabase("di-options-model"),
            ModelConstructor = modelBuilder =>
            {
                modelBuilder.Entity<Product>().HasKey(product => product.Id);
                modelBuilder.Entity<Product>().Property(product => product.Name).IsRequired();
            }
        };
        using var context = new EfCoreDbContext<CatalogMarker>(options);
        var entityType = context.Model.FindEntityType(typeof(Product));
        var nameProperty = entityType!.FindProperty(nameof(Product.Name));

        Assert.Equal("Microsoft.EntityFrameworkCore.InMemory", context.Database.ProviderName);
        Assert.Equal(typeof(Product), entityType.ClrType);
        Assert.NotNull(nameProperty);
        Assert.False(nameProperty!.IsNullable);
    }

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
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2aa19eb4d312932f1f451c84"><a href="~/run-actions/2aa19eb4d312932f1f451c84/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2aa19eb4d312932f1f451c84/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
