---
uid: Savvyio.Messaging.AcknowledgedEventArgs
example:
- *content
---
`AcknowledgedEventArgs` carries the shared message properties when a message is acknowledged. The example subscribes to `Acknowledged`, acknowledges a message with tenant metadata, and prints the observed property values.

```csharp
// Program.cs
using System;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Messaging;

var message = new Message<CreateOrderCommand>(
    "msg-42",
    new Uri("urn:orders"),
    "orders.created",
    new CreateOrderCommand("ORD-42"),
    new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));
message.Properties["tenant"] = "eu-west";
AcknowledgedEventArgs observed = null;
message.Acknowledged += (_, args) =>
{
    observed = args;
    return Task.CompletedTask;
};
await message.AcknowledgeAsync();

Console.WriteLine($"Tenant={observed.Properties["tenant"]}");
Console.WriteLine($"PropertiesCount={observed.Properties.Count}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="41a1b456f9d1b9f4acebf4e8"><a href="~/run-actions/41a1b456f9d1b9f4acebf4e8/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/41a1b456f9d1b9f4acebf4e8/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
