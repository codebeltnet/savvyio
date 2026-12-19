---
uid: Savvyio.Messaging.Message`1
example:
- *content
---
`Message<T>` wraps a request payload with envelope metadata such as identifier, source, type, and timestamp. The example creates an order command message and prints the envelope fields and payload order ID.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Messaging;

var message = new Message<CreateOrderCommand>(
    "msg-42",
    new Uri("urn:orders"),
    "orders.create",
    new CreateOrderCommand("ORD-42"),
    new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));

Console.WriteLine($"Id={message.Id}");
Console.WriteLine($"Source={message.Source}");
Console.WriteLine($"Type={message.Type}");
Console.WriteLine($"OrderId={message.Data.OrderId}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2bb68092fc296bd464295f8b"><a href="~/run-actions/2bb68092fc296bd464295f8b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2bb68092fc296bd464295f8b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

