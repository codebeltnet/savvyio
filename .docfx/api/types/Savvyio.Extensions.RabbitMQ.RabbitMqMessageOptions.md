---
uid: Savvyio.Extensions.RabbitMQ.RabbitMqMessageOptions
example:
- *content
---
`RabbitMqMessageOptions` holds the AMQP URL and message persistence shared by RabbitMQ queues and event buses. The example sets both values, validates the options, and prints the configured endpoint and persistence flag.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.RabbitMQ;

var options = new RabbitMqMessageOptions
{
    AmqpUrl = new Uri("amqp://guest:guest@localhost:5672"),
    Persistent = true
};
options.ValidateOptions();

Console.WriteLine($"AmqpUrl={options.AmqpUrl}");
Console.WriteLine($"Persistent={options.Persistent}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="7a45abe7506986742e956e83"><a href="~/run-actions/7a45abe7506986742e956e83/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/7a45abe7506986742e956e83/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
