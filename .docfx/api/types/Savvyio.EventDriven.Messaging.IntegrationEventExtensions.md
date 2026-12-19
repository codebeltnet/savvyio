---
uid: Savvyio.EventDriven.Messaging.IntegrationEventExtensions
example:
- *content
---
The following example shows how to wrap an integration event in a transport-friendly `Message<T>` by calling `ToMessage`.

```csharp
// Program.cs
using System;
using Savvyio.EventDriven;
using Savvyio.EventDriven.Messaging;
using Savvyio.Messaging;

var integrationEvent = new MemberWelcomeEmailQueued("member-42");
IMessage<MemberWelcomeEmailQueued> message = integrationEvent.ToMessage(
    new Uri("https://api.example.com/messages/member-42"),
    nameof(MemberWelcomeEmailQueued),
    options => options.MessageId = "msg-member-42");

Console.WriteLine($"Id={message.Id}");
Console.WriteLine($"Type={message.Type}");
Console.WriteLine($"Source={message.Source}");
Console.WriteLine($"Payload={message.Data.MemberId}");

public sealed record MemberWelcomeEmailQueued(string MemberId) : IntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="53c991d5e5837ce23da7260f"><a href="~/run-actions/53c991d5e5837ce23da7260f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/53c991d5e5837ce23da7260f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
