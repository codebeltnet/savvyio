---
uid: Savvyio.Extensions.DependencyInjection.QueueStorage.ServiceCollectionExtensions
example:
- *content
---
Register Azure Queue Storage command queues and event buses in the DI container with `AddAzureCommandQueue` and `AddAzureEventBus`. The example configures both registrations with a development storage queue and an Event Grid topic endpoint, then resolves the command and event channels from the built provider.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Commands;
using Savvyio.EventDriven;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.QueueStorage;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddAzureCommandQueue(options =>
{
    options.ConnectionString = "UseDevelopmentStorage=true";
    options.QueueName = "account-commands";
});
services.AddAzureEventBus(
    azureQueueSetup: options =>
    {
        options.ConnectionString = "UseDevelopmentStorage=true";
        options.QueueName = "account-events";
    },
    azureEventBusSetup: options =>
    {
        options.TopicEndpoint = new Uri("https://account.westeurope-1.eventgrid.azure.net/api/events");
    });

await using var provider = services.BuildServiceProvider();
var commandChannel = provider.GetRequiredService<IPointToPointChannel<ICommand>>();
var eventChannel = provider.GetRequiredService<IPublishSubscribeChannel<IIntegrationEvent>>();

Console.WriteLine($"CommandChannel={commandChannel is not null}");
Console.WriteLine($"EventChannel={eventChannel is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="165596a65650ec4f100c197d"><a href="~/run-actions/165596a65650ec4f100c197d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/165596a65650ec4f100c197d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

