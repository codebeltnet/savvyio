---
uid: Savvyio.Extensions.RabbitMQ.Commands.RabbitMqCommandQueue
example:
- *content
---
`RabbitMqCommandQueue` publishes and receives commands through RabbitMQ. The example configures a durable queue with persistent messages, constructs the queue with a `JsonMarshaller`, and verifies its command channel assignment.

```csharp
// Program.cs
using System;
using Savvyio.Commands;
using Savvyio.Extensions.RabbitMQ.Commands;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var options = new RabbitMqCommandQueueOptions
{
    AmqpUrl = new Uri("amqp://guest:guest@localhost:5672"),
    QueueName = "account-commands",
    Durable = true,
    Persistent = true
};
var queue = new RabbitMqCommandQueue(new JsonMarshaller(), options);
IPointToPointChannel<ICommand> channel = queue;

Console.WriteLine($"QueueName={options.QueueName}");
Console.WriteLine($"Durable={options.Durable}");
Console.WriteLine($"Channel={channel is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="929348ef3235ac864a7ab876"><a href="~/run-actions/929348ef3235ac864a7ab876/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/929348ef3235ac864a7ab876/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
