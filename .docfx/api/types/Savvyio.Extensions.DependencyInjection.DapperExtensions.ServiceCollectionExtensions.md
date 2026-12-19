---
uid: Savvyio.Extensions.DependencyInjection.DapperExtensions.ServiceCollectionExtensions
example:
- *content
---
Registering a DapperExtensions data store in Savvy I/O requires a connection factory from `AddDapperDataSource` (in the `Savvyio.Extensions.DependencyInjection.Dapper` namespace) and a data store bound via `AddDapperExtensionsDataStore`. The data source must be registered first; the data store registration picks up the same connection factory. The example registers both services with a SQLite connection factory, builds the provider, and resolves the store and data source.

```csharp
// Program.cs
using System;
using Microsoft.Data.Sqlite;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Data;
using Savvyio.Extensions.DapperExtensions;
using Savvyio.Extensions.DependencyInjection.Dapper;
using Savvyio.Extensions.DependencyInjection.DapperExtensions;

var services = new ServiceCollection();
services.AddDapperDataSource(options => options.ConnectionFactory = () => new SqliteConnection("Data Source=:memory:"));
services.AddDapperExtensionsDataStore<OrderProjection>();

using var provider = services.BuildServiceProvider();
var source = provider.GetRequiredService<Savvyio.Extensions.Dapper.IDapperDataSource>();
var store = provider.GetRequiredService<IPersistentDataStore<OrderProjection, DapperExtensionsQueryOptions<OrderProjection>>>();

Console.WriteLine($"Resolved={store is not null}");
Console.WriteLine($"DataSourceState={source.State}");

public sealed class OrderProjection
{
    public long Id { get; set; }

    public string Status { get; set; } = string.Empty;
}
```
