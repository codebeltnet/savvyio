---
uid: Savvyio.Extensions.SimpleQueueService.AmazonMessageReceiveOptions
example:
- *content
---
`AmazonMessageReceiveOptions` controls SQS polling batch size, timeouts, and message removal through `ReceiveContext`. The example sets out-of-range batch and polling values to show the documented clamping, toggles the processing flags, and validates the options.

```csharp
using System;
using Savvyio.Extensions.SimpleQueueService;

var options = new AmazonMessageOptions
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-commands")
};
options.ReceiveContext.NumberOfMessagesToTakePerRequest = 50;
options.ReceiveContext.PollingTimeout = TimeSpan.FromSeconds(45);
options.ReceiveContext.VisibilityTimeout = TimeSpan.FromSeconds(90);
options.ReceiveContext.AssumeMessageProcessed = false;
options.ReceiveContext.RemoveProcessedMessages = false;
options.ReceiveContext.UseApproximateNumberOfMessages = true;
options.ValidateOptions();

Console.WriteLine($"BatchSize={options.ReceiveContext.NumberOfMessagesToTakePerRequest}");
Console.WriteLine($"PollingTimeout={options.ReceiveContext.PollingTimeout}");
Console.WriteLine($"VisibilityTimeout={options.ReceiveContext.VisibilityTimeout}");
Console.WriteLine($"UseApproximate={options.ReceiveContext.UseApproximateNumberOfMessages}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="ce9bd9ce012710e6d571f1a9"><a href="~/run-actions/ce9bd9ce012710e6d571f1a9/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ce9bd9ce012710e6d571f1a9/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

