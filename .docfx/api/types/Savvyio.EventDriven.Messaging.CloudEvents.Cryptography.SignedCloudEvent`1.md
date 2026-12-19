---
uid: Savvyio.EventDriven.Messaging.CloudEvents.Cryptography.SignedCloudEvent`1
example:
- *content
---
This example shows how to wrap a CloudEvent together with the signature that protects its serialized envelope.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.EventDriven;
using Savvyio.EventDriven.Messaging.CloudEvents;
using Savvyio.EventDriven.Messaging.CloudEvents.Cryptography;
using Savvyio.Messaging;

var message = new Message<MemberCreatedEvent>("msg-42", new Uri("https://api.example.com/members"), "members.created", new MemberCreatedEvent("MEM-42"));
var cloudEvent = message.ToCloudEvent();
var signed = new SignedCloudEvent<MemberCreatedEvent>(cloudEvent, "signature-value");

Console.WriteLine($"Signature={signed.Signature}");
Console.WriteLine($"Specversion={signed.Specversion}");
Console.WriteLine($"MemberId={signed.Data.MemberId}");

public sealed record MemberCreatedEvent(string MemberId) : Request, IIntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="60dcbbe18b8ba40bfd70e765"><a href="~/run-actions/60dcbbe18b8ba40bfd70e765/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/60dcbbe18b8ba40bfd70e765/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
