---
uid: Savvyio.Messaging.MessageExtensions
example:
- *content
---
`Clone` creates a new message envelope that carries the same identity, source, type, timestamp, and payload. The example clones an order command message and prints the clone identity and order ID.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Messaging;

var original = new Message<CreateOrderCommand>(
    "msg-42",
    new Uri("urn:orders"),
    "orders.created",
    new CreateOrderCommand("ORD-42"),
    new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));
var clone = original.Clone();

Console.WriteLine($"NewInstance={!ReferenceEquals(original, clone)}");
Console.WriteLine($"ClonedId={clone.Id}");
Console.WriteLine($"ClonedOrder={clone.Data.OrderId}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="abd859810b641a9b6cdb9fe7"><a href="~/run-actions/abd859810b641a9b6cdb9fe7/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/abd859810b641a9b6cdb9fe7/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
