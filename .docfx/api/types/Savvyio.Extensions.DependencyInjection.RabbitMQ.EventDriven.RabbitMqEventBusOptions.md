---
uid: Savvyio.Extensions.DependencyInjection.RabbitMQ.EventDriven.RabbitMqEventBusOptions`1
example:
- *content
---
`RabbitMqEventBusOptions` carries the AMQP URL and exchange settings used when `AddRabbitMqEventBus` registers the RabbitMQ event bus in DI.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.RabbitMQ.EventDriven;

var options = new RabbitMqEventBusOptions<AccountMarker>
{
    AmqpUrl = new Uri("amqp://guest:guest@localhost:5672"),
    ExchangeName = "account-events",
    Persistent = true
};
options.ValidateOptions();

Console.WriteLine($"ExchangeName={options.ExchangeName}");
Console.WriteLine($"Persistent={options.Persistent}");
Console.WriteLine($"AmqpUrl={options.AmqpUrl}");

public sealed class AccountMarker { }
```
