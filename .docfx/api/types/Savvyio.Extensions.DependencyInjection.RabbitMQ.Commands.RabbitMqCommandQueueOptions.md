---
uid: Savvyio.Extensions.DependencyInjection.RabbitMQ.Commands.RabbitMqCommandQueueOptions`1
example:
- *content
---
`RabbitMqCommandQueueOptions` carries the AMQP URL and queue settings used when `AddRabbitMqCommandQueue` registers the RabbitMQ command queue in DI.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.RabbitMQ.Commands;

var options = new RabbitMqCommandQueueOptions<AccountMarker>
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
Console.WriteLine($"Persistent={options.Persistent}");
Console.WriteLine($"AutoAcknowledge={options.AutoAcknowledge}");

public sealed class AccountMarker { }
```
