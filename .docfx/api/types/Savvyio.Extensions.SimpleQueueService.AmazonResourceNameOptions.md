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
<div class="docfx-run-actions" data-example-id="aca7a47d845aca35569b8a1f"><a href="~/run-actions/aca7a47d845aca35569b8a1f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/aca7a47d845aca35569b8a1f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
