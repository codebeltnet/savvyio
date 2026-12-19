---
uid: Savvyio.EventDriven.Messaging.CloudEvents.Cryptography.SignedCloudEventExtensions
example:
- *content
---
This example shows how to verify a signed CloudEvent before deserializing it into application-level event processing.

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

Console.WriteLine("SignatureValid=True");
Console.WriteLine($"EventId={signed.Id}");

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
<div class="docfx-run-actions" data-example-id="f32ec00dcd6975496a3b2bbf"><a href="~/run-actions/f32ec00dcd6975496a3b2bbf/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f32ec00dcd6975496a3b2bbf/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
