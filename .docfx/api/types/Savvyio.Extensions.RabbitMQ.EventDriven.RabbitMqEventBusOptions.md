---
uid: Savvyio.Extensions.RabbitMQ.EventDriven.RabbitMqEventBusOptions
example:
- *content
---
`RabbitMqEventBusOptions` configures the AMQP URL, exchange name, and message persistence for RabbitMQ event publishing and subscription. The example validates the options and prints the configured exchange settings.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.RabbitMQ.EventDriven;

var options = new RabbitMqEventBusOptions
{
    AmqpUrl = new Uri("amqp://guest:guest@localhost:5672"),
    ExchangeName = "account-events",
    Persistent = true
};
options.ValidateOptions();

Console.WriteLine($"ExchangeName={options.ExchangeName}");
Console.WriteLine($"Persistent={options.Persistent}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f8db1fb8c27d7b5565c4362d"><a href="~/run-actions/f8db1fb8c27d7b5565c4362d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f8db1fb8c27d7b5565c4362d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
