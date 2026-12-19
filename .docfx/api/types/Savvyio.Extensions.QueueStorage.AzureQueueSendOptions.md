---
uid: Savvyio.Extensions.QueueStorage.AzureQueueSendOptions
example:
- *content
---
`AzureQueueSendOptions` configures message time-to-live and initial visibility for Azure Queue Storage sends. The example sets both values through `SendContext`, validates the queue options, and prints the resulting send settings.

```csharp
using System;
using Savvyio.Extensions.QueueStorage;

var options = new AzureQueueOptions
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-commands"
};
options.SendContext.TimeToLive = TimeSpan.FromDays(3);
options.SendContext.VisibilityTimeout = TimeSpan.FromSeconds(90);
options.ValidateOptions();

Console.WriteLine($"TimeToLive={options.SendContext.TimeToLive}");
Console.WriteLine($"VisibilityTimeout={options.SendContext.VisibilityTimeout}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1b0c9110ea4880d3577d5eda"><a href="~/run-actions/1b0c9110ea4880d3577d5eda/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1b0c9110ea4880d3577d5eda/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

