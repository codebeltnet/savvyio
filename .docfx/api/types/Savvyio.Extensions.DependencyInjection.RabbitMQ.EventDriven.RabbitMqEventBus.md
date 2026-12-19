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

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="818ee278515f2d71b84eaf9d"><a href="~/run-actions/818ee278515f2d71b84eaf9d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/818ee278515f2d71b84eaf9d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
