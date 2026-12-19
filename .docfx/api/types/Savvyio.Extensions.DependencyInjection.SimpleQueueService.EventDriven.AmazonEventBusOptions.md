---
uid: Savvyio.Extensions.DependencyInjection.SimpleQueueService.EventDriven.AmazonEventBusOptions`1
example:
- *content
---
`AmazonEventBusOptions<TMarker>` configures the AWS endpoint, credentials, and source queue for a marked event bus. The example creates valid options, calls `ValidateOptions`, and prints the queue URL and endpoint region.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.SimpleQueueService.EventDriven;

var options = new AmazonEventBusOptions<OrdersMarker>
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-events")
};
options.ValidateOptions();

Console.WriteLine($"SourceQueue={options.SourceQueue}");
Console.WriteLine($"Endpoint={options.Endpoint.SystemName}");

public sealed class OrdersMarker
{
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="73e7ba81ce4314e29ef008e8"><a href="~/run-actions/73e7ba81ce4314e29ef008e8/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/73e7ba81ce4314e29ef008e8/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->



