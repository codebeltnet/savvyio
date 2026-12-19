---
uid: Savvyio.EventDriven.Messaging.InMemoryEventBus
example:
- *content
---
`InMemoryEventBus` publishes and drains `IMessage<IIntegrationEvent>` envelopes in the same process without a broker. The example wraps an integration event with `ToMessage`, publishes it, subscribes to drain the queue, and prints the delivered email address.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Savvyio.EventDriven;
using Savvyio.EventDriven.Messaging;
using Savvyio.Messaging;

var bus = new InMemoryEventBus();
var delivered = new List<string>();
IMessage<IIntegrationEvent> message = new MemberInvitedEvent("jane@example.com")
    .ToMessage(new Uri("https://api.example.com/invitations"), nameof(MemberInvitedEvent));
await bus.PublishAsync(message);
await bus.SubscribeAsync((received, _) =>
{
    if (received.Data is MemberInvitedEvent invited)
    {
        delivered.Add(invited.EmailAddress);
    }

    return Task.CompletedTask;
});

Console.WriteLine($"Delivered={string.Join(",", delivered)}");

public sealed record MemberInvitedEvent(string EmailAddress) : IntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="bba01ba05f48fabe119c77e4"><a href="~/run-actions/bba01ba05f48fabe119c77e4/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/bba01ba05f48fabe119c77e4/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
