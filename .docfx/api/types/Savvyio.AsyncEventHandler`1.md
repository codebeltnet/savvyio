---
uid: Savvyio.AsyncEventHandler`1
example:
- *content
---
`AsyncEventHandler<TEventArgs>` is the asynchronous event delegate pattern used by Savvyio events. The example subscribes an asynchronous handler to a message pump event, enriches the event metadata, publishes the event, and prints the enriched values.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Savvyio;

var pump = new OrderMessagePump();
IDictionary<string, object> observed = new Dictionary<string, object>();
pump.MessageReceived += async (_, args) =>
{
    args.Metadata["orderId"] = args.OrderId;
    args.Metadata["source"] = "message-pump";
    observed = args.Metadata;
    await Task.CompletedTask;
};
await pump.PublishAsync("ORD-42");

Console.WriteLine($"OrderId={observed["orderId"]}");
Console.WriteLine($"Source={observed["source"]}");

public sealed class OrderMessagePump
{
    public event AsyncEventHandler<OrderMessageReceivedEventArgs> MessageReceived;

    public Task PublishAsync(string orderId) => MessageReceived?.Invoke(this, new OrderMessageReceivedEventArgs(orderId)) ?? Task.CompletedTask;
}

public sealed class OrderMessageReceivedEventArgs : EventArgs
{
    public OrderMessageReceivedEventArgs(string orderId)
    {
        OrderId = orderId;
        Metadata = new Dictionary<string, object>();
    }

    public string OrderId { get; }

    public IDictionary<string, object> Metadata { get; }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="5857b294dfed2a03bc029f08"><a href="~/run-actions/5857b294dfed2a03bc029f08/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/5857b294dfed2a03bc029f08/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
