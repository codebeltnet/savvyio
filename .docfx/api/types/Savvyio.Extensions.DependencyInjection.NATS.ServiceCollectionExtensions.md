---
uid: Savvyio.Extensions.DependencyInjection.NATS.ServiceCollectionExtensions
example:
- *content
---
Register NATS command queues and event buses in the DI container with `AddNatsCommandQueue` and `AddNatsEventBus`. Both methods configure NATS JetStream settings and register the concrete queue/bus types.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.NATS;
using Savvyio.Extensions.Text.Json;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddNatsCommandQueue(options =>
{
    options.NatsUrl = new Uri("nats://localhost:4222");
    options.Subject = "account-commands";
    options.StreamName = "savvyio-commands";
    options.ConsumerName = "account-consumer";
});
services.AddNatsEventBus(options =>
{
    options.NatsUrl = new Uri("nats://localhost:4222");
    options.Subject = "account-events";
});

await using var provider = services.BuildServiceProvider();
var commandChannel = provider.GetRequiredService<Savvyio.Messaging.IPointToPointChannel<Savvyio.Commands.ICommand>>();
var eventChannel = provider.GetRequiredService<Savvyio.Messaging.IPublishSubscribeChannel<Savvyio.EventDriven.IIntegrationEvent>>();
var configureCommand = provider.GetRequiredService<Action<Savvyio.Extensions.NATS.Commands.NatsCommandQueueOptions>>();
var commandOptions = new Savvyio.Extensions.NATS.Commands.NatsCommandQueueOptions();
configureCommand(commandOptions);
var configureEvent = provider.GetRequiredService<Action<Savvyio.Extensions.NATS.EventDriven.NatsEventBusOptions>>();
var eventOptions = new Savvyio.Extensions.NATS.EventDriven.NatsEventBusOptions();
configureEvent(eventOptions);

Console.WriteLine($"CommandChannel={commandChannel is not null}");
Console.WriteLine($"EventChannel={eventChannel is not null}");
Console.WriteLine($"CommandSubject={commandOptions.Subject}");
Console.WriteLine($"EventSubject={eventOptions.Subject}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2fa32c0fb5a88181cd992840"><a href="~/run-actions/2fa32c0fb5a88181cd992840/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2fa32c0fb5a88181cd992840/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
