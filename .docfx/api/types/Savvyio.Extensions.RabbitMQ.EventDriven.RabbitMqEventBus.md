---
uid: Savvyio.Extensions.RabbitMQ.EventDriven.RabbitMqEventBus
example:
- *content
---
`RabbitMqEventBus` publishes and subscribes to integration events through RabbitMQ. The example configures an exchange with persistent messages, constructs the bus with a `JsonMarshaller`, and verifies its publish-subscribe channel assignment.

```csharp
// Program.cs
using System;
using Savvyio.EventDriven;
using Savvyio.Extensions.RabbitMQ.EventDriven;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var options = new RabbitMqEventBusOptions
{
    AmqpUrl = new Uri("amqp://guest:guest@localhost:5672"),
    ExchangeName = "account-events",
    Persistent = true
};
var bus = new RabbitMqEventBus(new JsonMarshaller(), options);
IPublishSubscribeChannel<IIntegrationEvent> channel = bus;

Console.WriteLine($"ExchangeName={options.ExchangeName}");
Console.WriteLine($"Persistent={options.Persistent}");
Console.WriteLine($"Channel={channel is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4d5d947314195c307d9465fa"><a href="~/run-actions/4d5d947314195c307d9465fa/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4d5d947314195c307d9465fa/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
