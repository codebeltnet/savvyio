---
uid: Savvyio.Messaging.MessageAsyncEnumerable`1
example:
- *content
---
`MessageAsyncEnumerable<T>` acknowledges messages and invokes callbacks as the asynchronous sequence is consumed. The example enumerates one order command, acknowledges it with tenant properties, and prints the message and acknowledgment counts.

```csharp
// Program.cs
using System;
using System.Linq;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Messaging;

var acknowledged = 0;
var messages = new[]
{
    new Message<CreateOrderCommand>(
        "msg-42",
        new Uri("urn:orders"),
        "orders.created",
        new CreateOrderCommand("ORD-42"),
        new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc))
};
var stream = new MessageAsyncEnumerable<CreateOrderCommand>(messages, options =>
{
    options.MessageCallback = async message =>
    {
        message.Properties["tenant"] = "eu-west";
        await message.AcknowledgeAsync();
    };
    options.AcknowledgedPropertiesCallback = properties =>
    {
        acknowledged = properties.Count();
        return Task.CompletedTask;
    };
});
var count = 0;
await foreach (var message in stream)
{
    count++;
    Console.WriteLine($"Received={message.Data.OrderId}");
}
Console.WriteLine($"Messages={count}");
Console.WriteLine($"Acknowledged={acknowledged}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="0782636e0fcdcd74b9b51c9a"><a href="~/run-actions/0782636e0fcdcd74b9b51c9a/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/0782636e0fcdcd74b9b51c9a/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
