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
using Microsoft.Data.Sqlite;
using Savvyio.Extensions.Dapper;

var options = new DapperDataSourceOptions
{
    ConnectionFactory = () => new SqliteConnection("Data Source=:memory:")
};
options.ValidateOptions();

using var connection = options.ConnectionFactory();
connection.Open();
Console.WriteLine("ValidateOptions=Passed");
Console.WriteLine($"State={connection.State}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="3b5c645a601a6a1852c8c295"><a href="~/run-actions/3b5c645a601a6a1852c8c295/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3b5c645a601a6a1852c8c295/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
