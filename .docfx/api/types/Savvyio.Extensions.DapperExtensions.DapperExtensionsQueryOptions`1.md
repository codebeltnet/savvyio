---
uid: Savvyio.Extensions.DapperExtensions.DapperExtensionsQueryOptions`1
example:
- *content
---
This example shows how `DapperExtensionsQueryOptions<T>` expresses a field predicate that a `DapperExtensionsDataStore<T>` can apply.

```csharp
// Program.cs
using System;
using DapperExtensions;
using DapperExtensions.Predicate;
using Savvyio.Extensions.DapperExtensions;

var options = new DapperExtensionsQueryOptions<OrderProjection>
{
    Predicate = order => order.Status,
    Op = Operator.Eq,
    Value = "Pending"
};

Console.WriteLine($"Op={options.Op}");
Console.WriteLine($"Value={options.Value}");
Console.WriteLine($"UseColumnPrefix={options.UseColumnPrefix}");
Console.WriteLine($"Function={options.Function}");
Console.WriteLine($"PredicateBlock={options.Predicate?.ToString()}");

public sealed class OrderProjection
{
    public long Id { get; set; }

    public string Status { get; set; } = string.Empty;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="0d7b26c70a7c9dbe1d5cd9b7"><a href="~/run-actions/0d7b26c70a7c9dbe1d5cd9b7/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/0d7b26c70a7c9dbe1d5cd9b7/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
