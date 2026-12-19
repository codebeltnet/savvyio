---
uid: Savvyio.Extensions.DependencyInjection.Dapper.DapperDataSource`1
example:
- *content
---
The DI-registered `DapperDataSource<TContext>` is the concrete data source bound by `AddDapperDataSource`. Resolve it as `IDapperDataSource<TContext>` to obtain connections for Dapper data store operations. The example registers a marker-scoped data source with a SQLite connection factory and resolves it as `IDapperDataSource<OrdersMarker>` to show the open connection state and database name.

```csharp
// Program.cs
using System;
using Microsoft.Data.Sqlite;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.Dapper;

var services = new ServiceCollection();
services.AddDapperDataSource<OrdersMarker>(options => options.ConnectionFactory = () => new SqliteConnection("Data Source=:memory:"));

using var provider = services.BuildServiceProvider();
var source = provider.GetRequiredService<IDapperDataSource<OrdersMarker>>();

Console.WriteLine($"State={source.State}");
Console.WriteLine($"Database={source.Database}");

public sealed class OrdersMarker { }
```
