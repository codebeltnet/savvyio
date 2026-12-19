---
uid: Savvyio.EventDriven.Messaging.CloudEvents.Cryptography.CloudEventExtensions
example:
- *content
---
This example shows how to sign a CloudEvent before handing it to an external bus. The sample includes a simple marshaller and verifies that the resulting signed envelope carries a non-empty signature that subscribers can later validate.

```csharp
// Program.cs
using System;
using System.IO;
using System.Text;
using Savvyio;
using Savvyio.EventDriven;
using Savvyio.EventDriven.Messaging.CloudEvents;
using Savvyio.EventDriven.Messaging.CloudEvents.Cryptography;
using Savvyio.Messaging;
using Savvyio.Messaging.Cryptography;

var message = new Message<MemberCreatedEvent>(
    "msg-42",
    new Uri("https://api.example.com/members"),
    "members.created",
    new MemberCreatedEvent("MEM-42"),
    new DateTime(2026, 7, 1, 0, 0, 0, DateTimeKind.Utc));
var marshaller = new DemoMarshaller();
var signed = message.ToCloudEvent().SignCloudEvent(marshaller, options => options.SignatureSecret = new byte[] { 1, 2, 3 });
signed.CheckCloudEventSignature(marshaller, options => options.SignatureSecret = new byte[] { 1, 2, 3 });

Console.WriteLine($"SignatureLength={signed.Signature.Length}");
Console.WriteLine($"SignatureValid=True");

public sealed class DemoMarshaller : IMarshaller
{
    public Stream Serialize<TValue>(TValue value) => new MemoryStream(Encoding.UTF8.GetBytes(value?.ToString() ?? string.Empty));
    public Stream Serialize(object value, Type inputType) => Serialize(value?.ToString() ?? string.Empty);
    public TValue Deserialize<TValue>(Stream data) => throw new NotSupportedException();
    public object Deserialize(Stream data, Type returnType) => throw new NotSupportedException();
}

public sealed record MemberCreatedEvent(string MemberId) : Request, IIntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="25379b9503668c41a7b7aa49"><a href="~/run-actions/25379b9503668c41a7b7aa49/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/25379b9503668c41a7b7aa49/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
