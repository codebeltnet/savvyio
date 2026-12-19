---
uid: Savvyio.Extensions.DependencyInjection.SimpleQueueService.ServiceCollectionExtensions
example:
- *content
---
`AddAmazonCommandQueue` and `AddAmazonEventBus` register non-generic AWS SQS and SNS services in dependency injection. The example configures both with anonymous credentials, resolves the queue and bus, and prints their source queue URLs.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.SimpleQueueService;
using Savvyio.Extensions.DependencyInjection.Text.Json;
using Savvyio.Extensions.SimpleQueueService.Commands;
using Savvyio.Extensions.SimpleQueueService.EventDriven;

var services = new ServiceCollection();
services.AddSavvyIO();
services.AddJsonMarshaller();
services.AddAmazonCommandQueue(options =>
{
    options.Credentials = new Amazon.Runtime.AnonymousAWSCredentials();
    options.Endpoint = Amazon.RegionEndpoint.EUWest1;
    options.SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-commands");
});
services.AddAmazonEventBus(options =>
{
    options.Credentials = new Amazon.Runtime.AnonymousAWSCredentials();
    options.Endpoint = Amazon.RegionEndpoint.EUWest1;
    options.SourceQueue = new Uri("https://sqs.eu-west-1.amazonaws.com/123456789012/account-events");
});
using var provider = services.BuildServiceProvider();
var queue = provider.GetRequiredService<AmazonCommandQueue>();
var bus = provider.GetRequiredService<AmazonEventBus>();

Console.WriteLine($"CommandQueue={queue.Options.SourceQueue}");
Console.WriteLine($"EventQueue={bus.Options.SourceQueue}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="15662f5c501794e8815fb922"><a href="~/run-actions/15662f5c501794e8815fb922/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/15662f5c501794e8815fb922/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
