---
uid: Savvyio.Extensions.SimpleQueueService.ClientConfigExtensions
example:
- *content
---
`ClientConfigExtensions` validates an AWS client configuration pair and resolves the SQS and SNS configurations. The example builds the pair through `ConfigureClient`, checks `IsValid`, and prints both resolved regions.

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
options.ConfigureClient(config => config.RegionEndpoint = Amazon.RegionEndpoint.EUWest1);
var configurations = options.ClientConfigurations;
var isValid = configurations.IsValid();
var sqsConfig = configurations.SimpleQueueService();
var snsConfig = configurations.SimpleNotificationService();

Console.WriteLine($"IsValid={isValid}");
Console.WriteLine($"SqsRegion={sqsConfig.RegionEndpoint.SystemName}");
Console.WriteLine($"SnsRegion={snsConfig.RegionEndpoint.SystemName}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="8a43cd46358791759cce9848"><a href="~/run-actions/8a43cd46358791759cce9848/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/8a43cd46358791759cce9848/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
