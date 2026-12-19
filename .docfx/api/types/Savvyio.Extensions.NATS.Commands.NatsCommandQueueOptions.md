---
uid: Savvyio.Extensions.NATS.Commands.NatsCommandQueueOptions
example:
- *content
---
`NatsCommandQueueOptions` configures the NATS JetStream subject, stream, consumer, batch size, and message expiry for a command queue. The example validates the options and shows that a 60-second expiry enables the 5-second heartbeat.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.NATS.Commands;

var options = new NatsCommandQueueOptions
{
    NatsUrl = new Uri("nats://localhost:4222"),
    Subject = "account-commands",
    StreamName = "savvyio-commands",
    ConsumerName = "account-command-consumer",
    AutoAcknowledge = true,
    MaxMessages = 50,
    Expires = TimeSpan.FromSeconds(60)
};
options.ValidateOptions();

Console.WriteLine($"Subject={options.Subject}");
Console.WriteLine($"Stream={options.StreamName}");
Console.WriteLine($"MaxMessages={options.MaxMessages}");
Console.WriteLine($"Heartbeat={options.Heartbeat.TotalSeconds}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="c3c4831d7647a6ea73199305"><a href="~/run-actions/c3c4831d7647a6ea73199305/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c3c4831d7647a6ea73199305/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
