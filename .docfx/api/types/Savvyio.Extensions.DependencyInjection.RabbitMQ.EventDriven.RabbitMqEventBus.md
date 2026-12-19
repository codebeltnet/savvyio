---
uid: Savvyio.Extensions.DependencyInjection.RabbitMQ.EventDriven.RabbitMqEventBus`1
example:
- *content
---
`RabbitMqEventBus<TMarker>` is the DI-registered RabbitMQ event bus with a lifetime marker. Register it with `AddRabbitMqEventBus<TMarker>` and resolve `RabbitMqEventBus<TMarker>` from the provider; the example also applies the deferred options configuration and prints the exchange name and persistence flag.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.RabbitMQ;
using Savvyio.Extensions.DependencyInjection.RabbitMQ.EventDriven;
using Savvyio.Extensions.Text.Json;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddRabbitMqEventBus<AccountMarker>(options =>
{
    options.AmqpUrl = new Uri("amqp://guest:guest@localhost:5672");
    options.ExchangeName = "account-events";
    options.Persistent = true;
});

await using var provider = services.BuildServiceProvider();
var bus = provider.GetRequiredService<RabbitMqEventBus<AccountMarker>>();
var configure = provider.GetRequiredService<Action<RabbitMqEventBusOptions<AccountMarker>>>();
var options = new RabbitMqEventBusOptions<AccountMarker>();
configure(options);

Console.WriteLine($"BusResolved={bus is not null}");
Console.WriteLine($"ExchangeName={options.ExchangeName}");
Console.WriteLine($"Persistent={options.Persistent}");

public sealed class AccountMarker { }
```
