---
uid: Savvyio.Queries.QueryDispatcher
example:
- *content
---
`QueryDispatcher` resolves query handlers from a service locator and returns query results. The example registers an order total handler, dispatches a query for an order ID, and prints the computed total.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Dispatchers;
using Savvyio.Handlers;
using Savvyio.Queries;

var handler = new GetOrderTotalHandler();
var dispatcher = new QueryDispatcher(new ServiceLocator(serviceType =>
    serviceType == typeof(IQueryHandler) ? new IQueryHandler[] { handler } : Array.Empty<object>()));
var total = dispatcher.Query(new GetOrderTotalQuery("ORD-42"));

Console.WriteLine($"Total={total}");

public sealed class GetOrderTotalHandler : QueryHandler
{
    protected override void RegisterDelegates(IRequestReplyRegistry<IQuery> handlers)
    {
        handlers.Register<GetOrderTotalQuery, decimal>(query => query.OrderId.Length * 10m);
    }
}

public sealed record GetOrderTotalQuery(string OrderId) : Request, IQuery<decimal>;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="ce73d49848030d9ec62ed092"><a href="~/run-actions/ce73d49848030d9ec62ed092/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ce73d49848030d9ec62ed092/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
