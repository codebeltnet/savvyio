---
uid: Savvyio.Extensions.SimpleQueueService.EventDriven.AmazonEventBusOptions
example:
- *content
---
`AmazonEventBusOptions` configures the AWS endpoint, source queue, and receive polling behavior for an SNS/SQS event bus. The example sets the queue URL and timeouts, validates the options, and prints the resulting values.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.SimpleQueueService.EventDriven;

var options = new AmazonEventBusOptions
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-events")
};
options.ReceiveContext.PollingTimeout = TimeSpan.FromSeconds(20);
options.ReceiveContext.VisibilityTimeout = TimeSpan.FromSeconds(30);
options.ValidateOptions();

Console.WriteLine($"SourceQueue={options.SourceQueue}");
Console.WriteLine($"PollingTimeout={options.ReceiveContext.PollingTimeout}");
Console.WriteLine($"VisibilityTimeout={options.ReceiveContext.VisibilityTimeout}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1d7a1e0aa50d16091c78f15b"><a href="~/run-actions/1d7a1e0aa50d16091c78f15b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1d7a1e0aa50d16091c78f15b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


