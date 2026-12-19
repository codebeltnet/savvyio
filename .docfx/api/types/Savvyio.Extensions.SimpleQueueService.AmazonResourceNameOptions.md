---
uid: Savvyio.Extensions.SimpleQueueService.AmazonResourceNameOptions
example:
- *content
---
`AmazonResourceNameOptions` supplies the partition, region, and account ID used to build Amazon Resource Names for SQS queues and SNS topics. The example validates the options and prints the resulting queue and topic ARNs.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.SimpleQueueService;

var options = new AmazonResourceNameOptions
{
    Partition = "aws",
    Region = "eu-west-1",
    AccountId = "123456789012"
};
options.ValidateOptions();

var queueArn = $"arn:{options.Partition}:sqs:{options.Region}:{options.AccountId}:account-commands";
var topicArn = $"arn:{options.Partition}:sns:{options.Region}:{options.AccountId}:account-events";

Console.WriteLine($"QueueArn={queueArn}");
Console.WriteLine($"TopicArn={topicArn}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="63eaa7e611e4f933fce3f885"><a href="~/run-actions/63eaa7e611e4f933fce3f885/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/63eaa7e611e4f933fce3f885/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
