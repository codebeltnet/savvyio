---
uid: Savvyio.Queries.SavvyioOptionsExtensions
example:
- *content
---
`AddQueryHandler` and `AddQueryDispatcher` register query services on `SavvyioOptions`. The example chains both calls and prints the registered handler and dispatcher types and counts.

```csharp
// Program.cs
using System;
using System.Linq;
using Savvyio;
using Savvyio.Handlers;
using Savvyio.Queries;

var options = new SavvyioOptions()
    .AddQueryHandler<GetOrderTotalHandler>()
    .AddQueryDispatcher();

Console.WriteLine($"HandlerRegistered={options.HandlerImplementationTypes.Contains(typeof(GetOrderTotalHandler))}");
Console.WriteLine($"DispatcherRegistered={options.DispatcherImplementationTypes.Contains(typeof(QueryDispatcher))}");
Console.WriteLine($"Handlers={options.HandlerImplementationTypes.Count}");
Console.WriteLine($"Dispatchers={options.DispatcherImplementationTypes.Count}");

public sealed class GetOrderTotalHandler : QueryHandler
{
    protected override void RegisterDelegates(IRequestReplyRegistry<IQuery> handlers)
    {
        handlers.Register<GetOrderTotalQuery, decimal>(_ => 42m);
    }
}

public sealed record GetOrderTotalQuery(string OrderId) : Request, IQuery<decimal>;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="0e911dddaa87d80d9922ab33"><a href="~/run-actions/0e911dddaa87d80d9922ab33/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/0e911dddaa87d80d9922ab33/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
