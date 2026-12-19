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

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="bfedf7ba8fbab1d9825a82a8"><a href="~/run-actions/bfedf7ba8fbab1d9825a82a8/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/bfedf7ba8fbab1d9825a82a8/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
