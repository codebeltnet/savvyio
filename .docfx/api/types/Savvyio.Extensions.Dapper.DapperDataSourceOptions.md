---
uid: Savvyio.Extensions.Dapper.DapperDataSourceOptions
example:
- *content
---
`DapperDataSourceOptions` holds the `ConnectionFactory` delegate that `DapperDataSource<TContext>` uses to create `IDbConnection` instances. Setting `ConnectionFactory` to a lambda that opens a database connection is the minimum required configuration. The example configures a factory pointing at an in-memory SQLite database and confirms the options object passes validation.

```csharp
// Program.cs
using System;
using System.Data;
using System.Data.Common;
using System.Reflection;
using Microsoft.Data.Sqlite.Compatibility;
using Savvyio.Extensions.Dapper;

var options = new DapperDataSourceOptions
{
    ConnectionFactory = () => SqliteProvider.CreateConnection("Data Source=:memory:")
};
options.ValidateOptions();

using var connection = options.ConnectionFactory();
connection.Open();
Console.WriteLine("ValidateOptions=Passed");
Console.WriteLine($"State={connection.State}");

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
<div class="docfx-run-actions" data-example-id="5b4de5a5587ebb5f0098ddf6"><a href="~/run-actions/5b4de5a5587ebb5f0098ddf6/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/5b4de5a5587ebb5f0098ddf6/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
