---
uid: Savvyio.Extensions.DependencyInjection.Messaging.ServiceCollectionExtensions
example:
- *content
---
Registering transport-agnostic messaging in Savvy I/O uses `AddMessageQueue` for point-to-point command delivery and `AddMessageBus` for publish-subscribe event delivery. Both methods accept the service interface and the concrete implementation type, enabling seamless transport swapping between in-memory, RabbitMQ, NATS, and cloud brokers. The example registers a command queue and an event bus, resolves both channels from the provider, and sends a command and publishes an event through them.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;
using Cuemon.Threading;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Commands;
using Savvyio.Commands.Messaging;
using Savvyio.EventDriven;
using Savvyio.EventDriven.Messaging;
using Savvyio.Extensions.DependencyInjection.Messaging;
using Savvyio.Messaging;
using IPointToPointChannel = Savvyio.Messaging.IPointToPointChannel<Savvyio.Commands.ICommand>;
using IPublishSubscribeChannel = Savvyio.Messaging.IPublishSubscribeChannel<Savvyio.EventDriven.IIntegrationEvent>;

var services = new ServiceCollection();
services.AddMessageQueue<OrderCommandQueue, ICommand>();
services.AddMessageBus<OrderEventBus, IIntegrationEvent>();

using var provider = services.BuildServiceProvider();
var queue = provider.GetRequiredService<IPointToPointChannel>();
var bus = provider.GetRequiredService<IPublishSubscribeChannel>();

await queue.SendAsync(new[] { new CreateOrderCommand("ORD-42").ToMessage(new Uri("https://api.example.com/commands/orders"), nameof(CreateOrderCommand)) });
await foreach (var message in queue.ReceiveAsync())
{
    Console.WriteLine($"Queued={((CreateOrderCommand)message.Data).OrderId}");
}

await bus.SubscribeAsync((message, _) =>
{
    Console.WriteLine($"Published={((OrderPlacedEvent)message.Data).OrderId}");
    return Task.CompletedTask;
});
await bus.PublishAsync(new OrderPlacedEvent("ORD-42").ToMessage(new Uri("https://api.example.com/events/orders"), nameof(OrderPlacedEvent)));

public sealed class OrderCommandQueue : IPointToPointChannel<ICommand>
{
    private readonly Queue<IMessage<ICommand>> _messages = new();

    public async IAsyncEnumerable<IMessage<ICommand>> ReceiveAsync(Action<AsyncOptions> setup = null)
    {
        await Task.CompletedTask;
        while (_messages.Count > 0)
        {
            yield return _messages.Dequeue();
        }
    }

    public Task SendAsync(IEnumerable<IMessage<ICommand>> messages, Action<AsyncOptions> setup = null)
    {
        foreach (var message in messages)
        {
            _messages.Enqueue(message);
        }
        return Task.CompletedTask;
    }
}

public sealed class OrderEventBus : IPublishSubscribeChannel<IIntegrationEvent>
{
    private Func<IMessage<IIntegrationEvent>, CancellationToken, Task> _handler;

    public async Task PublishAsync(IMessage<IIntegrationEvent> message, Action<AsyncOptions> setup = null)
    {
        if (_handler != null)
        {
            await _handler(message, CancellationToken.None);
        }
    }

    public Task SubscribeAsync(Func<IMessage<IIntegrationEvent>, CancellationToken, Task> asyncHandler, Action<SubscribeAsyncOptions> setup = null)
    {
        _handler = asyncHandler;
        return Task.CompletedTask;
    }
}

public sealed record CreateOrderCommand(string OrderId) : Command;

public sealed record OrderPlacedEvent(string OrderId) : IntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="a70b3c76a6c3f5d578222441"><a href="~/run-actions/a70b3c76a6c3f5d578222441/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/a70b3c76a6c3f5d578222441/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
