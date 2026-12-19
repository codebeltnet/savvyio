---
uid: Savvyio.Extensions.DependencyInjection.Dapper.DapperDataSourceOptions`1
example:
- *content
---
`DapperDataSourceOptions<TContext>` holds the `ConnectionFactory` and `Lifetime` values populated when `AddDapperDataSource` is called. The `ConnectionFactory` property must produce an open database connection. The example configures the options with a SQLite factory, validates them, and shows that the factory yields an open connection.

```csharp
// Program.cs
using System;
using System.Data.Common;
using System.Reflection;
using Microsoft.Data.Sqlite.Compatibility;
using Savvyio.Extensions.DependencyInjection.Dapper;

var options = new DapperDataSourceOptions<OrdersMarker>
{
    ConnectionFactory = () => SqliteProvider.CreateConnection("Data Source=:memory:")
};
options.ValidateOptions();

using var connection = options.ConnectionFactory();
connection.Open();
Console.WriteLine($"State={connection.State}");
Console.WriteLine($"Timeout={connection.ConnectionTimeout}");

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
<div class="docfx-run-actions" data-example-id="275bdda95bb540d01ec128a2"><a href="~/run-actions/275bdda95bb540d01ec128a2/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/275bdda95bb540d01ec128a2/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
