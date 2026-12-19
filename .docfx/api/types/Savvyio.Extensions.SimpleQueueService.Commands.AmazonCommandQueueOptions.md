---
uid: Savvyio.Extensions.SimpleQueueService.Commands.AmazonCommandQueueOptions
example:
- *content
---
`AmazonCommandQueueOptions` configures AWS credentials, the region endpoint, source queue, and receive settings for an SQS command queue. The example sets the queue URL and batch size, validates the options, and prints the resolved settings.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.SimpleQueueService.Commands;

var options = new AmazonCommandQueueOptions
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-commands")
};
options.ReceiveContext.NumberOfMessagesToTakePerRequest = 5;
options.ReceiveContext.RemoveProcessedMessages = true;
options.ValidateOptions();

Console.WriteLine($"Endpoint={options.Endpoint.SystemName}");
Console.WriteLine($"BatchSize={options.ReceiveContext.NumberOfMessagesToTakePerRequest}");
Console.WriteLine($"RemoveProcessed={options.ReceiveContext.RemoveProcessedMessages}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="52ca430c82871e8730d5c9df"><a href="~/run-actions/52ca430c82871e8730d5c9df/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/52ca430c82871e8730d5c9df/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

