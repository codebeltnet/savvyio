---
uid: Savvyio.Extensions.SimpleQueueService.EventDriven.StringExtensions
example:
- *content
---
`ToSnsUri` converts an SNS topic name into an Amazon Resource Name URI using the configured partition, region, and account. The example builds the topic URI and prints it.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.SimpleQueueService.EventDriven;

var topicUri = "account-events".ToSnsUri(options =>
{
    options.Partition = "aws";
    options.Region = "eu-west-1";
    options.AccountId = "123456789012";
});

Console.WriteLine($"TopicUri={topicUri}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="8fcae9350fef045f16ed379f"><a href="~/run-actions/8fcae9350fef045f16ed379f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/8fcae9350fef045f16ed379f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
