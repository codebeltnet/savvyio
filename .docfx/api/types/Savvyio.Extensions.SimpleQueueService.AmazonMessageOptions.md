---
uid: Savvyio.Extensions.SimpleQueueService.AmazonMessageOptions
example:
- *content
---
`AmazonMessageOptions` holds the AWS credentials, region endpoint, and SQS queue URL shared by SQS and SNS message types. The example configures all three values, validates the options, and prints the endpoint region and queue URL.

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
options.ValidateOptions();

Console.WriteLine($"Endpoint={options.Endpoint.SystemName}");
Console.WriteLine($"SourceQueue={options.SourceQueue}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="c732886cb843ab84df848411"><a href="~/run-actions/c732886cb843ab84df848411/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c732886cb843ab84df848411/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
