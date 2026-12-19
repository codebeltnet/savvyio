---
uid: Savvyio.Messaging.Cryptography.MessageExtensions
example:
- *content
---
`Sign` wraps a message in a cryptographically signed envelope using the configured marshaller and HMAC secret. The example signs an order command message and prints the envelope identity, payload order ID, and signature length.

```csharp
// Program.cs
using System;
using System.IO;
using System.Text;
using Savvyio;
using Savvyio.Messaging;
using Savvyio.Messaging.Cryptography;

var message = new Message<CreateOrderCommand>(
    "msg-42",
    new Uri("urn:orders"),
    "orders.created",
    new CreateOrderCommand("ORD-42"),
    new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));
ISignedMessage<CreateOrderCommand> signed = message.Sign(new DemoMarshaller(), options => options.SignatureSecret = new byte[] { 1, 2, 3 });

Console.WriteLine($"Id={signed.Id}");
Console.WriteLine($"OrderId={signed.Data.OrderId}");
Console.WriteLine($"SignatureLength={signed.Signature.Length}");

public sealed record CreateOrderCommand(string OrderId) : Request;

public sealed class DemoMarshaller : IMarshaller
{
    public Stream Serialize<TValue>(TValue value) => new MemoryStream(Encoding.UTF8.GetBytes(value?.ToString() ?? string.Empty));

    public Stream Serialize(object value, Type inputType) => Serialize(value?.ToString() ?? string.Empty);

    public TValue Deserialize<TValue>(Stream data) => throw new NotSupportedException();

    public object Deserialize(Stream data, Type returnType) => throw new NotSupportedException();
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="7b252e0e6f0a0b46600315a0"><a href="~/run-actions/7b252e0e6f0a0b46600315a0/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7b252e0e6f0a0b46600315a0/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
