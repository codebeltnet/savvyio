---
uid: Savvyio.EventDriven.Messaging.CloudEvents.MessageExtensions
example:
- *content
---
This example shows how to convert a message envelope into a CloudEvents-compliant envelope before publishing it externally.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.EventDriven;
using Savvyio.EventDriven.Messaging.CloudEvents;
using Savvyio.Messaging;

var message = new Message<MemberCreatedEvent>("msg-42", new Uri("https://api.example.com/members"), "members.created", new MemberCreatedEvent("MEM-42"));
ICloudEvent<MemberCreatedEvent> cloudEvent = message.ToCloudEvent();

Console.WriteLine($"Specversion={cloudEvent.Specversion}");
Console.WriteLine($"Id={cloudEvent.Id}");
Console.WriteLine($"Type={cloudEvent.Type}");
Console.WriteLine($"MemberId={cloudEvent.Data.MemberId}");

public sealed record MemberCreatedEvent(string MemberId) : Request, IIntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="c35e2387a4ae767d7a60c5f7"><a href="~/run-actions/c35e2387a4ae767d7a60c5f7/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c35e2387a4ae767d7a60c5f7/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
