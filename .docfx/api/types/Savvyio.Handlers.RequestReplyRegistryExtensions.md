---
uid: Savvyio.Handlers.RequestReplyRegistryExtensions
example:
- *content
---
`RegisterAsync` adapts a task-returning query handler to the cancellation-aware request-reply registry overload. The example registers a query handler on a recording registry, invokes it, and prints the query result.

```csharp
// Program.cs
using System;
using System.Threading;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Handlers;

var registry = new RecordingRegistry();
registry.RegisterAsync<GetOrderQuery, string>(query => Task.FromResult($"Order {query.OrderId}"));
var result = await registry.InvokeAsync(new GetOrderQuery("ORD-42"));

Console.WriteLine($"Result={result}");

public sealed record GetOrderQuery(string OrderId) : Request;

public sealed class RecordingRegistry : IRequestReplyRegistry<IRequest>
{
    private Func<GetOrderQuery, CancellationToken, Task<string>> _handler;

    public void Register<T, TResponse>(Func<T, TResponse> handler) where T : class, IRequest
    {
    }

    public void RegisterAsync<T, TResponse>(Func<T, CancellationToken, Task<TResponse>> handler) where T : class, IRequest
    {
        if (typeof(T) == typeof(GetOrderQuery) && typeof(TResponse) == typeof(string))
        {
            _handler = (Func<GetOrderQuery, CancellationToken, Task<string>>)(object)handler;
        }
    }

    public Task<string> InvokeAsync(GetOrderQuery query)
    {
        return _handler(query, CancellationToken.None);
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="991ab1728fcca2c7f305c4d8"><a href="~/run-actions/991ab1728fcca2c7f305c4d8/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/991ab1728fcca2c7f305c4d8/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

