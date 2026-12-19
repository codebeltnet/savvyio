---
uid: Savvyio.Extensions.DependencyInjection.Dapper.DapperDataSource`1
example:
- *content
---
The DI-registered `DapperDataSource<TContext>` is the concrete data source bound by `AddDapperDataSource`. Resolve it as `IDapperDataSource<TContext>` to obtain connections for Dapper data store operations. The example registers a marker-scoped data source with a SQLite connection factory and resolves it as `IDapperDataSource<OrdersMarker>` to show the open connection state and database name.

```csharp
// Program.cs
using System;
using System.Data.Common;
using System.Reflection;
using Microsoft.Data.Sqlite.Compatibility;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.Dapper;

var services = new ServiceCollection();
services.AddDapperDataSource<OrdersMarker>(options => options.ConnectionFactory = () => SqliteProvider.CreateConnection("Data Source=:memory:"));

using var provider = services.BuildServiceProvider();
DapperDataSource<OrdersMarker> source = provider.GetRequiredService<DapperDataSource<OrdersMarker>>();

Console.WriteLine($"State={source.State}");
Console.WriteLine($"Database={source.Database}");

public sealed class OrdersMarker { }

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
<div class="docfx-run-actions" data-example-id="8ac17f799dc2bbc2438deb69"><a href="~/run-actions/8ac17f799dc2bbc2438deb69/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/8ac17f799dc2bbc2438deb69/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
