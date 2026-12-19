---
uid: Savvyio.Extensions.QueueStorage.EventDriven.AzureEventBus
example:
- *content
---
`AzureEventBus` publishes integration events through Azure Event Grid and receives them through Azure Queue Storage. The example configures both clients, constructs the bus with a `JsonMarshaller`, and verifies its channel and topic endpoint health target.

```csharp
// Program.cs
using System;
using Savvyio.EventDriven;
using Savvyio.Extensions.QueueStorage;
using Savvyio.Extensions.QueueStorage.EventDriven;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var queueOptions = new AzureQueueOptions
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-integration-events"
};
var busOptions = new AzureEventBusOptions
{
    TopicEndpoint = new Uri("https://orders.westeurope-1.eventgrid.azure.net/api/events")
};
var bus = new AzureEventBus(new JsonMarshaller(), queueOptions, busOptions);
IPublishSubscribeChannel<IIntegrationEvent> channel = bus;

Console.WriteLine($"QueueName={queueOptions.QueueName}");
Console.WriteLine($"TopicEndpoint={bus.GetHealthCheckTarget()}");
Console.WriteLine($"Channel={channel is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="0bec15e442786f6c5173121e"><a href="~/run-actions/0bec15e442786f6c5173121e/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/0bec15e442786f6c5173121e/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


