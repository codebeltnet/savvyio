---
uid: Savvyio.Extensions.DependencyInjection.RabbitMQ.ServiceCollectionExtensions
example:
- *content
---
Register RabbitMQ command queues and event buses in the DI container with `AddRabbitMqCommandQueue` and `AddRabbitMqEventBus`. Both methods configure AMQP connection settings and register the concrete queue/bus types.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Commands;
using Savvyio.EventDriven;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.RabbitMQ;
using Savvyio.Extensions.RabbitMQ.Commands;
using Savvyio.Extensions.RabbitMQ.EventDriven;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddRabbitMqCommandQueue(options =>
{
    options.AmqpUrl = new Uri("amqp://guest:guest@localhost:5672");
    options.QueueName = "account-commands";
    options.Durable = true;
});
services.AddRabbitMqEventBus(options =>
{
    options.AmqpUrl = new Uri("amqp://guest:guest@localhost:5672");
    options.ExchangeName = "account-events";
});

await using var provider = services.BuildServiceProvider();
var commandChannel = provider.GetRequiredService<IPointToPointChannel<ICommand>>();
var eventChannel = provider.GetRequiredService<IPublishSubscribeChannel<IIntegrationEvent>>();
var configureCommand = provider.GetRequiredService<Action<RabbitMqCommandQueueOptions>>();
var commandOptions = new RabbitMqCommandQueueOptions();
configureCommand(commandOptions);
var configureEvent = provider.GetRequiredService<Action<RabbitMqEventBusOptions>>();
var eventOptions = new RabbitMqEventBusOptions();
configureEvent(eventOptions);

Console.WriteLine($"CommandChannel={commandChannel is not null}");
Console.WriteLine($"EventChannel={eventChannel is not null}");
Console.WriteLine($"QueueName={commandOptions.QueueName}");
Console.WriteLine($"ExchangeName={eventOptions.ExchangeName}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2145e0d349e269442b14c219"><a href="~/run-actions/2145e0d349e269442b14c219/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2145e0d349e269442b14c219/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
