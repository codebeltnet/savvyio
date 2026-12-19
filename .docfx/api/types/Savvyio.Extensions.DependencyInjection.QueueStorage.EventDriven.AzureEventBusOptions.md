---
uid: Savvyio.Extensions.DependencyInjection.QueueStorage.EventDriven.AzureEventBusOptions`1
example:
- *content
---
`AzureEventBusOptions` (or its DI generic variant) carries the Azure Event Grid topic endpoint settings used when `AddAzureEventBus` registers the event bus in DI.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.QueueStorage.EventDriven;

var options = new AzureEventBusOptions<AccountMarker>
{
    TopicEndpoint = new Uri("https://account.westeurope-1.eventgrid.azure.net/api/events")
};
options.ValidateOptions();

Console.WriteLine($"TopicEndpoint={options.TopicEndpoint}");
Console.WriteLine($"HasCredential={options.Credential is not null}");

public sealed class AccountMarker { }
```

