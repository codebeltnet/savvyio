---
uid: Savvyio.Extensions.QueueStorage.AzureQueueReceiveOptions
example:
- *content
---
`AzureQueueReceiveOptions` configures batch size and message visibility for Azure Queue Storage consumers. The example sets both values through `ReceiveContext`, validates the queue options, and prints the resulting receive settings.

```csharp
using System;
using Savvyio.Extensions.QueueStorage;

var options = new AzureQueueOptions
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-commands"
};
options.ReceiveContext.NumberOfMessagesToTakePerRequest = 20;
options.ReceiveContext.VisibilityTimeout = TimeSpan.FromMinutes(5);
options.ValidateOptions();

Console.WriteLine($"BatchSize={options.ReceiveContext.NumberOfMessagesToTakePerRequest}");
Console.WriteLine($"VisibilityTimeout={options.ReceiveContext.VisibilityTimeout}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4d1efc327aa87a2eafd36d8b"><a href="~/run-actions/4d1efc327aa87a2eafd36d8b/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4d1efc327aa87a2eafd36d8b/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

