---
uid: Savvyio.Extensions.DependencyInjection.Dapper.DapperDataSourceOptions`1
example:
- *content
---
`DapperDataSourceOptions<TContext>` holds the `ConnectionFactory` and `Lifetime` values populated when `AddDapperDataSource` is called. The `ConnectionFactory` property must produce an open database connection. The example configures the options with a SQLite factory, validates them, and shows that the factory yields an open connection.

```csharp
// Program.cs
using System;
using Microsoft.Data.Sqlite;
using Savvyio.Extensions.DependencyInjection.Dapper;

var options = new DapperDataSourceOptions<OrdersMarker>
{
    ConnectionFactory = () => new SqliteConnection("Data Source=:memory:")
};
options.ValidateOptions();

using var connection = options.ConnectionFactory();
connection.Open();
Console.WriteLine($"State={connection.State}");
Console.WriteLine($"Timeout={connection.ConnectionTimeout}");

public sealed class OrdersMarker { }
```
