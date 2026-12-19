---
uid: Savvyio.Extensions.EFCore.EfCoreDataSourceOptions
example:
- *content
---
`EfCoreDataSourceOptions` configures how `EfCoreDataSource` builds its `DbContext` model and provider. The test configures an in-memory provider with a required product name, inspects the built model, and asserts the provider, entity type, and required property.

```csharp
using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Savvyio;
using Savvyio.Extensions.EFCore;
using Xunit;

namespace Savvyio.Extensions.EFCore;

public class EfCoreDataSourceOptionsTest
{
    [Fact]
    public void ModelConstructor_ShouldConfigureModelWithRequiredProperties()
    {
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
        var entityType = source.DbContext.Model.FindEntityType(typeof(Product));

        Assert.NotNull(entityType);
        var nameProperty = entityType!.FindProperty(nameof(Product.Name));
        Assert.NotNull(nameProperty);
        Assert.Equal("Microsoft.EntityFrameworkCore.InMemory", source.DbContext.Database.ProviderName);
        Assert.Equal(typeof(Product), entityType.ClrType);
        Assert.False(nameProperty!.IsNullable);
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
<div class="docfx-run-actions" data-example-id="c86d89887fcc984823c900ee"><a href="~/run-actions/c86d89887fcc984823c900ee/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c86d89887fcc984823c900ee/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
