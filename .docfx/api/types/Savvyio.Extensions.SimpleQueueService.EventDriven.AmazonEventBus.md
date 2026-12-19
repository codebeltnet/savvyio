---
uid: Savvyio.Extensions.SimpleQueueService.EventDriven.AmazonEventBus
example:
- *content
---
`AmazonEventBus` publishes and subscribes to integration events through Amazon SNS and SQS. The example configures anonymous credentials and a region endpoint, constructs the bus with a `JsonMarshaller`, and verifies its channel and health check target.

```csharp
// Program.cs
using System;
using Savvyio.EventDriven;
using Savvyio.Extensions.SimpleQueueService;
using Savvyio.Extensions.SimpleQueueService.EventDriven;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var options = new AmazonEventBusOptions
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-events")
};
var bus = new AmazonEventBus(new JsonMarshaller(), options);
IPublishSubscribeChannel<IIntegrationEvent> channel = bus;

Console.WriteLine($"SourceQueue={bus.Options.SourceQueue}");
Console.WriteLine($"Channel={channel is not null}");
Console.WriteLine($"HealthTarget={bus.GetHealthCheckTarget() is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="385fccd80c9306ccbce6e686"><a href="~/run-actions/385fccd80c9306ccbce6e686/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/385fccd80c9306ccbce6e686/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
