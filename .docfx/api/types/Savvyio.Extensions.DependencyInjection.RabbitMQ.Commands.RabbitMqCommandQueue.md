---
uid: Savvyio.Extensions.DependencyInjection.RabbitMQ.Commands.RabbitMqCommandQueue`1
example:
- *content
---
`RabbitMqCommandQueue<TMarker>` is the DI-registered RabbitMQ command queue with a lifetime marker. Register it with `AddRabbitMqCommandQueue<TMarker>` and resolve `RabbitMqCommandQueue<TMarker>` from the provider; the example also applies the deferred options configuration and prints the queue name and durability flag.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.RabbitMQ;
using Savvyio.Extensions.DependencyInjection.RabbitMQ.Commands;
using Savvyio.Extensions.Text.Json;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddRabbitMqCommandQueue<AccountMarker>(options =>
{
    options.AmqpUrl = new Uri("amqp://guest:guest@localhost:5672");
    options.QueueName = "account-commands";
    options.Durable = true;
});

await using var provider = services.BuildServiceProvider();
var queue = provider.GetRequiredService<RabbitMqCommandQueue<AccountMarker>>();
var configure = provider.GetRequiredService<Action<RabbitMqCommandQueueOptions<AccountMarker>>>();
var options = new RabbitMqCommandQueueOptions<AccountMarker>();
configure(options);

Console.WriteLine($"QueueResolved={queue is not null}");
Console.WriteLine($"QueueName={options.QueueName}");
Console.WriteLine($"Durable={options.Durable}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="4396c139412d1e528f0e8f46"><a href="~/run-actions/4396c139412d1e528f0e8f46/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/4396c139412d1e528f0e8f46/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
