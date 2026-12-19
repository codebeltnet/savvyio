---
uid: Savvyio.Extensions.DependencyInjection.QueueStorage.EventDriven.AzureEventBus`1
example:
- *content
---
`AzureEventBus<TMarker>` is the DI-registered Azure Queue Storage event bus with a lifetime marker. Register it with `AddAzureEventBus<TMarker>` and resolve `AzureEventBus<TMarker>` from the provider; the example also applies the deferred queue and event bus options configuration and prints the queue name and topic endpoint.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.QueueStorage;
using Savvyio.Extensions.DependencyInjection.QueueStorage.EventDriven;
using Savvyio.Extensions.Text.Json;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddAzureEventBus<AccountMarker>(
    azureQueueSetup: options =>
    {
        options.ConnectionString = "UseDevelopmentStorage=true";
        options.QueueName = "account-events";
    },
    azureEventBusSetup: options =>
    {
        options.TopicEndpoint = new Uri("https://account.westeurope-1.eventgrid.azure.net/api/events");
    });

await using var provider = services.BuildServiceProvider();
var bus = provider.GetRequiredService<AzureEventBus<AccountMarker>>();
var configureQueue = provider.GetRequiredService<Action<AzureQueueOptions<AccountMarker>>>();
var queueOptions = new AzureQueueOptions<AccountMarker>();
configureQueue(queueOptions);
var configureBus = provider.GetRequiredService<Action<AzureEventBusOptions<AccountMarker>>>();
var busOptions = new AzureEventBusOptions<AccountMarker>();
configureBus(busOptions);

Console.WriteLine($"EventBusResolved={bus is not null}");
Console.WriteLine($"QueueName={queueOptions.QueueName}");
Console.WriteLine($"TopicEndpoint={busOptions.TopicEndpoint}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="fc529c727a5f0e5786e35941"><a href="~/run-actions/fc529c727a5f0e5786e35941/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/fc529c727a5f0e5786e35941/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
