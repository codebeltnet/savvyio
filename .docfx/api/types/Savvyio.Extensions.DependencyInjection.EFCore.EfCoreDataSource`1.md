---
uid: Savvyio.Extensions.DependencyInjection.EFCore.EfCoreDataSource`1
example:
- *content
---
`EfCoreDataSource<TMarker>` is resolved through its marker interface from dependency injection. The test registers the marked source, stores a product through its entity set, saves changes, and asserts the persisted product.

```csharp
using System;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.InMemory;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.EFCore;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.EFCore;

public class EfCoreDataSourceTest
{
    [Fact]
    public async Task AddEfCoreDataSource_ShouldResolveMarkedSourceAndPersistEntity()
    {
        var services = new ServiceCollection();
        services.AddEfCoreDataSource<CatalogMarker>(options =>
        {
            options.ContextConfigurator = builder => builder.UseInMemoryDatabase("di-source-persistence");
            options.ModelConstructor = modelBuilder => modelBuilder.Entity<Product>().HasKey(product => product.Id);
        });
        using var provider = services.BuildServiceProvider();
        var source = provider.GetRequiredService<IEfCoreDataSource<CatalogMarker>>();
        var id = Guid.Parse("66666666-6666-6666-6666-666666666666");
        source.Set<Product>().Add(new Product(id, "Starter kit"));
        await source.SaveChangesAsync();

        var stored = source.Set<Product>().Single();

        Assert.Equal("Starter kit", stored.Name);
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
<div class="docfx-run-actions" data-example-id="7744c6a611c30c2b86942d8b"><a href="~/run-actions/7744c6a611c30c2b86942d8b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7744c6a611c30c2b86942d8b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
