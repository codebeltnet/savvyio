---
uid: Savvyio.EventDriven.Messaging.CloudEvents.CloudEvent`1
example:
- *content
---
This example shows how to convert a transport message into a concrete CloudEvent envelope and add extension attributes before publishing it. The explicit CloudEvent<T> type is then available for downstream inspection of specversion, payload, and custom partition metadata.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.EventDriven;
using Savvyio.EventDriven.Messaging.CloudEvents;
using Savvyio.Messaging;

var message = new Message<MemberCreatedEvent>("msg-42", new Uri("https://api.example.com/members"), "members.created", new MemberCreatedEvent("MEM-42"));
var cloudEvent = (CloudEvent<MemberCreatedEvent>)message.ToCloudEvent();
cloudEvent["partitionkey"] = "members";

Console.WriteLine($"Specversion={cloudEvent.Specversion}");
Console.WriteLine($"Partitionkey={cloudEvent["partitionkey"]}");
Console.WriteLine($"MemberId={cloudEvent.Data.MemberId}");

public sealed record MemberCreatedEvent(string MemberId) : Request, IIntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="5fefb42af36729a7ca04106d"><a href="~/run-actions/5fefb42af36729a7ca04106d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/5fefb42af36729a7ca04106d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
