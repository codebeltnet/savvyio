---
uid: Savvyio.Extensions.DependencyInjection.SimpleQueueService.EventDriven.AmazonEventBus`1
example:
- *content
---
`AddAmazonEventBus<TMarker>` registers a marked AWS SNS/SQS event bus for dependency injection. The example configures anonymous credentials and a queue URL, resolves the marked bus, and verifies its publish-subscribe channel registration.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.EventDriven;
using Savvyio.Extensions.DependencyInjection.Messaging;
using Savvyio.Extensions.DependencyInjection.SimpleQueueService;
using Savvyio.Extensions.DependencyInjection.SimpleQueueService.EventDriven;
using Savvyio.Extensions.DependencyInjection.Text.Json;

var services = new ServiceCollection();
services.AddJsonMarshaller();
services.AddAmazonEventBus<OrdersMarker>(options =>
{
    options.Credentials = new Amazon.Runtime.AnonymousAWSCredentials();
    options.Endpoint = Amazon.RegionEndpoint.EUWest1;
    options.SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-events");
});
using var provider = services.BuildServiceProvider();
var bus = provider.GetRequiredService<AmazonEventBus<OrdersMarker>>();
IPublishSubscribeChannel<IIntegrationEvent, OrdersMarker> channel = bus;

Console.WriteLine($"SourceQueue={bus.Options.SourceQueue}");
Console.WriteLine($"Channel={channel is not null}");

public sealed class OrdersMarker
{
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="afbb4512f098da3ecb769a9b"><a href="~/run-actions/afbb4512f098da3ecb769a9b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/afbb4512f098da3ecb769a9b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

