---
uid: Savvyio.Extensions.QueueStorage.AzureQueueReceiveOptions
example:
- *content
---
`AzureQueueReceiveOptions` configures batch size and message visibility for Azure Queue Storage consumers. The example sets both values through `ReceiveContext`, validates the queue options, and prints the resulting receive settings.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.QueueStorage;

var options = new AzureQueueOptions
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-commands"
};
AzureQueueReceiveOptions receiveOptions = options.ReceiveContext;
receiveOptions.NumberOfMessagesToTakePerRequest = 20;
receiveOptions.VisibilityTimeout = TimeSpan.FromMinutes(5);
options.ValidateOptions();

Console.WriteLine($"BatchSize={receiveOptions.NumberOfMessagesToTakePerRequest}");
Console.WriteLine($"VisibilityTimeout={receiveOptions.VisibilityTimeout}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="253d777a6e113c782c0200de"><a href="~/run-actions/253d777a6e113c782c0200de/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/253d777a6e113c782c0200de/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

