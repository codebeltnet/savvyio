---
uid: Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands.AmazonCommandQueue`1
example:
- *content
---
`AddAmazonCommandQueue<TMarker>` registers a marked AWS SQS command queue for dependency injection. The example configures anonymous credentials and a queue URL, resolves the marked queue, and verifies its channel registration and source queue.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Commands;
using Savvyio.Extensions.DependencyInjection.Messaging;
using Savvyio.Extensions.DependencyInjection.SimpleQueueService;
using Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands;
using Savvyio.Extensions.DependencyInjection.Text.Json;

var services = new ServiceCollection();
services.AddJsonMarshaller();
services.AddAmazonCommandQueue<OrdersMarker>(options =>
{
    options.Credentials = new Amazon.Runtime.AnonymousAWSCredentials();
    options.Endpoint = Amazon.RegionEndpoint.EUWest1;
    options.SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-commands");
});
using var provider = services.BuildServiceProvider();
var queue = provider.GetRequiredService<AmazonCommandQueue<OrdersMarker>>();
IPointToPointChannel<ICommand, OrdersMarker> channel = queue;

Console.WriteLine($"SourceQueue={queue.Options.SourceQueue}");
Console.WriteLine($"Channel={channel is not null}");

public sealed class OrdersMarker
{
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f32238432a88844793f3007b"><a href="~/run-actions/f32238432a88844793f3007b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f32238432a88844793f3007b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
