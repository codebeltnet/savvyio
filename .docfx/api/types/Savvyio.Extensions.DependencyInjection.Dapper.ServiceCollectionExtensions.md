---
uid: Savvyio.Extensions.DependencyInjection.Dapper.ServiceCollectionExtensions
example:
- *content
---
Wiring Dapper persistence into Savvy I/O requires two sequential registrations: `AddDapperDataSource` to register the connection factory and `IDapperDataSource`, and `AddDapperDataStore` to bind each data store implementation to its service interface. The connection factory lambda must return an IDbConnection instance; the data source must be registered before the data stores. The example registers a SQLite-backed data source and a Dapper data store, then resolves both to show the open data source and a projection returned by the store.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Cuemon.Threading;
using System.Data.Common;
using System.Reflection;
using Microsoft.Data.Sqlite.Compatibility;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Data;
using Savvyio.Extensions.DependencyInjection.Dapper;

var services = new ServiceCollection();
services.AddDapperDataSource(options => options.ConnectionFactory = () => SqliteProvider.CreateConnection("Data Source=:memory:"));
services.AddDapperDataStore<OrderProjectionStore, OrderProjection>();

using var provider = services.BuildServiceProvider();
var source = provider.GetRequiredService<Savvyio.Extensions.Dapper.IDapperDataSource>();
var store = provider.GetRequiredService<IPersistentDataStore<OrderProjection, Savvyio.Extensions.Dapper.DapperQueryOptions>>();
var projection = await store.GetByIdAsync(42);

Console.WriteLine($"DataSourceState={source.State}");
Console.WriteLine($"Projection={projection.Id}:{projection.Status}");

public sealed class OrderProjection
{
    public long Id { get; set; }

    public string Status { get; set; } = string.Empty;
}

public sealed class OrderProjectionStore : Savvyio.Extensions.Dapper.DapperDataStore<OrderProjection, Savvyio.Extensions.Dapper.DapperQueryOptions>
{
    public OrderProjectionStore(Savvyio.Extensions.Dapper.IDapperDataSource source) : base(source)
    {
    }

    public override Task CreateAsync(OrderProjection dto, Action<AsyncOptions> setup = null) => Task.CompletedTask;

    public override Task UpdateAsync(OrderProjection dto, Action<AsyncOptions> setup = null) => Task.CompletedTask;

    public override Task<OrderProjection> GetByIdAsync(object id, Action<AsyncOptions> setup = null)
    {
        return Task.FromResult(new OrderProjection { Id = Convert.ToInt64(id), Status = "Pending" });
    }

    public override Task<IEnumerable<OrderProjection>> FindAllAsync(Action<Savvyio.Extensions.Dapper.DapperQueryOptions> setup = null)
    {
        return Task.FromResult<IEnumerable<OrderProjection>>(Array.Empty<OrderProjection>());
    }

    public override Task DeleteAsync(OrderProjection dto, Action<AsyncOptions> setup = null) => Task.CompletedTask;
}

public static class SqliteProvider
{
    public static DbConnection CreateConnection(string connectionString)
    {
        var assembly = Assembly.Load("Microsoft.Data.Sqlite");
        var connectionType = assembly.GetType("Microsoft.Data.Sqlite.SqliteConnection");
        return (DbConnection)Activator.CreateInstance(connectionType, connectionString);
    }
}

namespace Microsoft.Data.Sqlite.Compatibility.Marker
{
    internal static class PackageReference
    {
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="eb3e8007c6fcfd4fcf76e0c3"><a href="~/run-actions/eb3e8007c6fcfd4fcf76e0c3/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/eb3e8007c6fcfd4fcf76e0c3/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
