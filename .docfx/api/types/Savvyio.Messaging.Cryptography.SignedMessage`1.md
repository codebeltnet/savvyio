---
uid: Savvyio.Messaging.Cryptography.SignedMessage`1
example:
- *content
---
`SignedMessage<T>` wraps a message together with its cryptographic signature. The example constructs a signed message from an order command message and prints the identifier, signature, and payload order ID.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Messaging;
using Savvyio.Messaging.Cryptography;

var message = new Message<CreateOrderCommand>(
    "msg-42",
    new Uri("urn:orders"),
    "orders.create",
    new CreateOrderCommand("ORD-42"),
    new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));
var signed = new SignedMessage<CreateOrderCommand>(message, "hmac-signature-value");

Console.WriteLine($"Id={signed.Id}");
Console.WriteLine($"Signature={signed.Signature}");
Console.WriteLine($"OrderId={signed.Data.OrderId}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4364da2a43d14075ba28cd5a"><a href="~/run-actions/4364da2a43d14075ba28cd5a/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4364da2a43d14075ba28cd5a/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

