---
uid: Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands.AmazonCommandQueueOptions`1
example:
- *content
---
`AmazonCommandQueueOptions<TMarker>` configures the AWS endpoint, credentials, and source queue for a marked command queue. The example creates valid options, calls `ValidateOptions`, and prints the queue URL and endpoint region.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands;

var options = new AmazonCommandQueueOptions<OrdersMarker>
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-commands")
};
options.ValidateOptions();

Console.WriteLine($"SourceQueue={options.SourceQueue}");
Console.WriteLine($"Endpoint={options.Endpoint.SystemName}");

public sealed class OrdersMarker
{
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f817c54f8798c64f22c75ab1"><a href="~/run-actions/f817c54f8798c64f22c75ab1/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f817c54f8798c64f22c75ab1/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->



