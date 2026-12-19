---
uid: Savvyio.Extensions.QueueStorage.Commands.AzureCommandQueue
example:
- *content
---
`AzureCommandQueue` sends and receives `IMessage<ICommand>` envelopes through Azure Queue Storage. The example configures the development storage emulator, constructs the queue with a `JsonMarshaller`, and verifies its channel and health check target.

```csharp
// Program.cs
using System;
using Savvyio.Commands;
using Savvyio.Extensions.QueueStorage;
using Savvyio.Extensions.QueueStorage.Commands;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var options = new AzureQueueOptions
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-commands"
};
var queue = new AzureCommandQueue(new JsonMarshaller(), options);
IPointToPointChannel<ICommand> channel = queue;

Console.WriteLine($"QueueName={options.QueueName}");
Console.WriteLine($"Channel={channel is not null}");
Console.WriteLine($"HealthTarget={queue.GetHealthCheckTarget() is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="3505bb6c9dd2cbdd2ed5e690"><a href="~/run-actions/3505bb6c9dd2cbdd2ed5e690/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3505bb6c9dd2cbdd2ed5e690/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


