---
uid: Savvyio.Extensions.SimpleQueueService.AmazonMessageReceiveOptions
example:
- *content
---
`AmazonMessageReceiveOptions` controls SQS polling batch size, timeouts, and message removal through `ReceiveContext`. The example sets out-of-range batch and polling values to show the documented clamping, toggles the processing flags, and validates the options.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.SimpleQueueService;

var options = new AmazonMessageOptions
{
    Credentials = new Amazon.Runtime.AnonymousAWSCredentials(),
    Endpoint = Amazon.RegionEndpoint.EUWest1,
    SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-commands")
};
AmazonMessageReceiveOptions receiveOptions = options.ReceiveContext;
receiveOptions.NumberOfMessagesToTakePerRequest = 50;
receiveOptions.PollingTimeout = TimeSpan.FromSeconds(45);
receiveOptions.VisibilityTimeout = TimeSpan.FromSeconds(90);
receiveOptions.AssumeMessageProcessed = false;
receiveOptions.RemoveProcessedMessages = false;
receiveOptions.UseApproximateNumberOfMessages = true;
options.ValidateOptions();

Console.WriteLine($"BatchSize={receiveOptions.NumberOfMessagesToTakePerRequest}");
Console.WriteLine($"PollingTimeout={receiveOptions.PollingTimeout}");
Console.WriteLine($"VisibilityTimeout={receiveOptions.VisibilityTimeout}");
Console.WriteLine($"UseApproximate={receiveOptions.UseApproximateNumberOfMessages}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="8c3eec01d4577689c396ab33"><a href="~/run-actions/8c3eec01d4577689c396ab33/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/8c3eec01d4577689c396ab33/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

