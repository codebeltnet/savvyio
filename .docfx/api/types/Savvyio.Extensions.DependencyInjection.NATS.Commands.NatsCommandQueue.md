---
uid: Savvyio.Extensions.DependencyInjection.NATS.Commands.NatsCommandQueue`1
example:
- *content
---
`NatsCommandQueue<TMarker>` is the DI-registered NATS command queue with a lifetime marker. Register it with `AddNatsCommandQueue<TMarker>` and resolve `NatsCommandQueue<TMarker>` from the provider; the example also applies the deferred options configuration and prints the subject, stream, and consumer names.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.NATS;
using Savvyio.Extensions.DependencyInjection.NATS.Commands;
using Savvyio.Extensions.Text.Json;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddNatsCommandQueue<AccountMarker>(options =>
{
    options.NatsUrl = new Uri("nats://localhost:4222");
    options.Subject = "account-commands";
    options.StreamName = "savvyio-commands";
    options.ConsumerName = "account-consumer";
});

await using var provider = services.BuildServiceProvider();
var queue = provider.GetRequiredService<NatsCommandQueue<AccountMarker>>();
var configure = provider.GetRequiredService<Action<NatsCommandQueueOptions<AccountMarker>>>();
var options = new NatsCommandQueueOptions<AccountMarker>();
configure(options);

Console.WriteLine($"QueueResolved={queue is not null}");
Console.WriteLine($"Subject={options.Subject}");
Console.WriteLine($"StreamName={options.StreamName}");
Console.WriteLine($"ConsumerName={options.ConsumerName}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="6c09d60635438bc931032d6c"><a href="~/run-actions/6c09d60635438bc931032d6c/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/6c09d60635438bc931032d6c/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

