---
uid: Savvyio.Extensions.RabbitMQ.Commands.RabbitMqCommandQueueOptions
example:
- *content
---
`RabbitMqCommandQueueOptions` configures the AMQP URL, queue durability, message persistence, and acknowledgement mode for command delivery. The example validates the options and prints the resulting queue settings.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.RabbitMQ.Commands;

var options = new RabbitMqCommandQueueOptions
{
    AmqpUrl = new Uri("amqp://guest:guest@localhost:5672"),
    QueueName = "account-commands",
    Durable = true,
    Persistent = true,
    AutoAcknowledge = false
};
options.ValidateOptions();

Console.WriteLine($"QueueName={options.QueueName}");
Console.WriteLine($"Durable={options.Durable}");
Console.WriteLine($"AutoAcknowledge={options.AutoAcknowledge}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f5600855a6682bb558a8e2f5"><a href="~/run-actions/f5600855a6682bb558a8e2f5/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f5600855a6682bb558a8e2f5/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
