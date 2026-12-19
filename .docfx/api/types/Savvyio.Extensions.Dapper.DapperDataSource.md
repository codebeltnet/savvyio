---
uid: Savvyio.Extensions.Dapper.DapperDataSource
example:
- *content
---
`DapperDataSource<TContext>` is the Savvy I/O base class that wraps a Dapper connection factory. Subclass it to provide a named connection source, then inject the instance into `DapperDataStore<T, TContext>` subclasses so they share one connection lifecycle. The example creates a concrete data source, opens a connection from it, and verifies the connection is non-null.

```csharp
// Program.cs
using System;
using System.Data.Common;
using System.Reflection;
using Microsoft.Data.Sqlite.Compatibility;
using Savvyio.Extensions.Dapper;

using var source = new DapperDataSource(new DapperDataSourceOptions
{
    ConnectionFactory = () => SqliteProvider.CreateConnection("Data Source=:memory:")
});

using var transaction = source.BeginTransaction();
Console.WriteLine($"State={source.State}");
Console.WriteLine($"Database={source.Database}");
Console.WriteLine($"IsolationLevel={transaction.IsolationLevel}");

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
<div class="docfx-run-actions" data-example-id="b1d92866d2053b7f6689b34f"><a href="~/run-actions/b1d92866d2053b7f6689b34f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/b1d92866d2053b7f6689b34f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
