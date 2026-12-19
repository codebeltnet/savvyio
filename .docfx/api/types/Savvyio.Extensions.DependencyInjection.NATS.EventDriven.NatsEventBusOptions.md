---
uid: Savvyio.Extensions.DependencyInjection.NATS.EventDriven.NatsEventBusOptions`1
example:
- *content
---
`NatsEventBusOptions` (or its DI generic variant) carries the NATS server URL and subject settings used when `AddNatsEventBus` registers the NATS event bus in DI.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.NATS.EventDriven;

var options = new NatsEventBusOptions<AccountMarker>
{
    NatsUrl = new Uri("nats://localhost:4222"),
    Subject = "account-events"
};
options.ValidateOptions();

Console.WriteLine($"Subject={options.Subject}");
Console.WriteLine($"NatsUrl={options.NatsUrl}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1288917e9ed2a8e7c1725787"><a href="~/run-actions/1288917e9ed2a8e7c1725787/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1288917e9ed2a8e7c1725787/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

