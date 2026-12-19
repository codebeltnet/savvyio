---
uid: Savvyio.Extensions.DependencyInjection.NATS.Commands.NatsCommandQueueOptions`1
example:
- *content
---
`NatsCommandQueueOptions<TMarker>` carries the NATS JetStream stream, consumer, subject, and connection settings for a DI-registered NATS command queue.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.NATS.Commands;

var options = new NatsCommandQueueOptions<AccountMarker>
{
    NatsUrl = new Uri("nats://localhost:4222"),
    Subject = "account-commands",
    StreamName = "savvyio-commands",
    ConsumerName = "account-consumer",
    Expires = TimeSpan.FromSeconds(30)
};
options.ValidateOptions();

Console.WriteLine($"Subject={options.Subject}");
Console.WriteLine($"StreamName={options.StreamName}");
Console.WriteLine($"ConsumerName={options.ConsumerName}");
Console.WriteLine($"MaxMessages={options.MaxMessages}");
Console.WriteLine($"Heartbeat={options.Heartbeat}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="a6012d25e6b57fdb7de66c3c"><a href="~/run-actions/a6012d25e6b57fdb7de66c3c/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/a6012d25e6b57fdb7de66c3c/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
