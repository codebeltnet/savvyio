---
uid: Savvyio.Extensions.QueueStorage.AzureQueueSendOptions
example:
- *content
---
`AzureQueueSendOptions` configures message time-to-live and initial visibility for Azure Queue Storage sends. The example sets both values through `SendContext`, validates the queue options, and prints the resulting send settings.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.QueueStorage;

var options = new AzureQueueOptions
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-commands"
};
AzureQueueSendOptions sendOptions = options.SendContext;
sendOptions.TimeToLive = TimeSpan.FromDays(3);
sendOptions.VisibilityTimeout = TimeSpan.FromSeconds(90);
options.ValidateOptions();

Console.WriteLine($"TimeToLive={sendOptions.TimeToLive}");
Console.WriteLine($"VisibilityTimeout={sendOptions.VisibilityTimeout}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="057ad537e73fd9ea03c104de"><a href="~/run-actions/057ad537e73fd9ea03c104de/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/057ad537e73fd9ea03c104de/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

