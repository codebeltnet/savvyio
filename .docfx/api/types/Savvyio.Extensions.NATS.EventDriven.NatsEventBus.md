---
uid: Savvyio.Extensions.NATS.EventDriven.NatsEventBus
example:
- *content
---
`NatsEventBus` publishes and subscribes to `IMessage<IIntegrationEvent>` envelopes through NATS JetStream. The example configures the NATS URL and subject, constructs the bus with a `JsonMarshaller`, and verifies its publish-subscribe channel assignment.

```csharp
// Program.cs
using System;
using Savvyio.EventDriven;
using Savvyio.Extensions.NATS.EventDriven;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var options = new NatsEventBusOptions
{
    NatsUrl = new Uri("nats://localhost:4222"),
    Subject = "integration-events"
};
var bus = new NatsEventBus(new JsonMarshaller(), options);
IPublishSubscribeChannel<IIntegrationEvent> channel = bus;

Console.WriteLine($"Subject={options.Subject}");
Console.WriteLine($"Channel={channel is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="81e630bdf83704dfb64c6c18"><a href="~/run-actions/81e630bdf83704dfb64c6c18/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/81e630bdf83704dfb64c6c18/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->



