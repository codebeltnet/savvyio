---
uid: Savvyio.Extensions.SimpleQueueService.Commands.AmazonCommandQueue
example:
- *content
---
`AmazonCommandQueue` sends and receives commands through Amazon SQS. The example configures anonymous credentials and a region endpoint, constructs the queue with a `JsonMarshaller`, and verifies its channel and health check target.

```csharp
// Program.cs
using System;
using Savvyio.Commands;
using Savvyio.Extensions.SimpleQueueService;
using Savvyio.Extensions.SimpleQueueService.Commands;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var options = new AmazonCommandQueueOptions
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-commands")
};
var queue = new AmazonCommandQueue(new JsonMarshaller(), options);
IPointToPointChannel<ICommand> channel = queue;

Console.WriteLine($"SourceQueue={queue.Options.SourceQueue}");
Console.WriteLine($"Channel={channel is not null}");
Console.WriteLine($"HealthTarget={queue.GetHealthCheckTarget() is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="417a7c3dfb0a0e9569239f83"><a href="~/run-actions/417a7c3dfb0a0e9569239f83/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/417a7c3dfb0a0e9569239f83/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
