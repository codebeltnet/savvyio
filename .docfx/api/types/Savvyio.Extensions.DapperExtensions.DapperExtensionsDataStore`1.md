---
uid: Savvyio.Extensions.DapperExtensions.DapperExtensionsDataStore`1
example:
- *content
---
`DapperExtensionsDataStore<T>` provides automatic CRUD operations for the entity type `T` using the DapperExtensions library. The example configures the SQLite dialect, creates an in-memory order table, inserts two projections through `CreateAsync`, updates one through `UpdateAsync`, and filters with `FindAllAsync` to print the row counts per status.

```csharp
// Program.cs
using System;
using System.Linq;
using DapperExtensions;
using DapperExtensions.Sql;
using Microsoft.Data.Sqlite;
using Savvyio.Extensions.Dapper;
using Savvyio.Extensions.DapperExtensions;

DapperAsyncExtensions.SqlDialect = new SqliteDialect();

var options = new DapperDataSourceOptions
{
    ConnectionFactory = () =>
    {
        var connection = new SqliteConnection("Data Source=:memory:");
        connection.Open();
        using var command = connection.CreateCommand();
        command.CommandText = "CREATE TABLE OrderProjection (Id INTEGER PRIMARY KEY, Status VARCHAR(64))";
        command.ExecuteNonQuery();
        return connection;
    }
};

using var source = new DapperDataSource(options);
using var store = new DapperExtensionsDataStore<OrderProjection>(source);

await store.CreateAsync(new OrderProjection { Status = "Pending" });
await store.CreateAsync(new OrderProjection { Status = "Shipped" });

var pending = await store.FindAllAsync(o =>
{
    o.Predicate = order => order.Status;
    o.Value = "Pending";
});

var first = pending.First();
first.Status = "Shipped";
await store.UpdateAsync(first);

var shipped = await store.FindAllAsync(o =>
{
    o.Predicate = order => order.Status;
    o.Value = "Shipped";
});

Console.WriteLine($"PendingRows={pending.Count()}");
Console.WriteLine($"ShippedRows={shipped.Count()}");

public sealed class OrderProjection
{
    public long Id { get; set; }

    public string Status { get; set; } = string.Empty;
}
```
