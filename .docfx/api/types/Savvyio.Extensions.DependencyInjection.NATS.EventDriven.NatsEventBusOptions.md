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

