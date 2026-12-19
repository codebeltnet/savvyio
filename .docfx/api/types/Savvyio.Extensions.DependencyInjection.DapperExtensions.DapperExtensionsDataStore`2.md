---
uid: Savvyio.Extensions.DependencyInjection.DapperExtensions.DapperExtensionsDataStore`2
example:
- *content
---
The DI-registered `DapperExtensionsDataStore<T, TContext>` resolves as `IPersistentDataStore<T, DapperExtensionsQueryOptions<T>, TContext>` when registered via `AddDapperExtensionsDataStore`. Supply the data source created by `AddDapperDataSource<TContext>` and the concrete store type. The example registers both marker-scoped services with a SQLite connection factory and resolves the store to show that the DI wiring yields an open data source and a usable store.

```csharp
// Program.cs
using System;
using System.Data.Common;
using System.Reflection;
using Microsoft.Data.Sqlite.Compatibility;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DapperExtensions;
using Savvyio.Extensions.DependencyInjection.Dapper;
using Savvyio.Extensions.DependencyInjection.DapperExtensions;

var services = new ServiceCollection();
services.AddDapperDataSource<OrdersMarker>(options => options.ConnectionFactory = () => SqliteProvider.CreateConnection("Data Source=:memory:"));
services.AddDapperExtensionsDataStore<OrderProjection, OrdersMarker>();

using var provider = services.BuildServiceProvider();
var source = provider.GetRequiredService<IDapperDataSource<OrdersMarker>>();
var store = provider.GetRequiredService<Savvyio.Extensions.DependencyInjection.Data.IPersistentDataStore<OrderProjection, DapperExtensionsQueryOptions<OrderProjection>, OrdersMarker>>();

Console.WriteLine($"Resolved={store is not null}");
Console.WriteLine($"DataSourceState={source.State}");

public sealed class OrdersMarker { }

public sealed class OrderProjection
{
    public long Id { get; set; }

    public string Status { get; set; } = string.Empty;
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
<div class="docfx-run-actions" data-example-id="548e6ddc623c67596a48a918"><a href="~/run-actions/548e6ddc623c67596a48a918/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/548e6ddc623c67596a48a918/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
