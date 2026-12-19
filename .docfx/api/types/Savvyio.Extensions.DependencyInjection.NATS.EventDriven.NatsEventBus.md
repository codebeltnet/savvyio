---
uid: Savvyio.Extensions.DependencyInjection.NATS.EventDriven.NatsEventBus`1
example:
- *content
---
`NatsEventBus<TMarker>` is the DI-registered NATS event bus with a lifetime marker. Register it with `AddNatsEventBus<TMarker>` and resolve `NatsEventBus<TMarker>` from the provider; the example also applies the deferred options configuration and prints the subject and NATS URL.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.NATS;
using Savvyio.Extensions.DependencyInjection.NATS.EventDriven;
using Savvyio.Extensions.Text.Json;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddNatsEventBus<AccountMarker>(options =>
{
    options.NatsUrl = new Uri("nats://localhost:4222");
    options.Subject = "account-events";
});

await using var provider = services.BuildServiceProvider();
var bus = provider.GetRequiredService<NatsEventBus<AccountMarker>>();
var configure = provider.GetRequiredService<Action<NatsEventBusOptions<AccountMarker>>>();
var options = new NatsEventBusOptions<AccountMarker>();
configure(options);

Console.WriteLine($"BusResolved={bus is not null}");
Console.WriteLine($"Subject={options.Subject}");
Console.WriteLine($"NatsUrl={options.NatsUrl}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="014852551e811ecd4ccbb269"><a href="~/run-actions/014852551e811ecd4ccbb269/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/014852551e811ecd4ccbb269/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


