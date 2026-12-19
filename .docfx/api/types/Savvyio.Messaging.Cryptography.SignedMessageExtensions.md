---
uid: Savvyio.Messaging.Cryptography.SignedMessageExtensions
example:
- *content
---
`CheckSignature` verifies a signed message with the expected secret and rejects tampered messages. The example signs an order command, verifies the valid secret, confirms a wrong secret is rejected, and prints both outcomes.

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
var signed = message.Sign(new DemoMarshaller(), options => options.SignatureSecret = new byte[] { 1, 2, 3 });
signed.CheckSignature(new DemoMarshaller(), options => options.SignatureSecret = new byte[] { 1, 2, 3 });
var wrongSecretRejected = false;
try
{
    signed.CheckSignature(new DemoMarshaller(), options => options.SignatureSecret = new byte[] { 9, 8, 7 });
}
catch (ArgumentOutOfRangeException)
{
    wrongSecretRejected = true;
}

Console.WriteLine($"SignatureValid=True");
Console.WriteLine($"WrongSecretRejected={wrongSecretRejected}");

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
<div class="docfx-run-actions" data-example-id="c0fda3d26e7aae5e81a1dd73"><a href="~/run-actions/c0fda3d26e7aae5e81a1dd73/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c0fda3d26e7aae5e81a1dd73/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
