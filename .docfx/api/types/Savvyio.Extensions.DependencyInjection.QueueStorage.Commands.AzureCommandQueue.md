---
uid: Savvyio.Extensions.DependencyInjection.QueueStorage.Commands.AzureCommandQueue`1
example:
- *content
---
`AzureCommandQueue<TMarker>` is the DI-registered Azure Queue Storage command queue with a lifetime marker. Register it with `AddAzureCommandQueue<TMarker>` and resolve `AzureCommandQueue<TMarker>` from the provider; the example also applies the deferred options configuration and prints the configured queue name and connection string.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection;
using Savvyio.Extensions.DependencyInjection.QueueStorage;
using Savvyio.Extensions.DependencyInjection.QueueStorage.Commands;
using Savvyio.Extensions.Text.Json;

var services = new ServiceCollection();
services.AddMarshaller<JsonMarshaller>();
services.AddAzureCommandQueue<AccountMarker>(options =>
{
    options.ConnectionString = "UseDevelopmentStorage=true";
    options.QueueName = "account-commands";
});

await using var provider = services.BuildServiceProvider();
var queue = provider.GetRequiredService<AzureCommandQueue<AccountMarker>>();
var configure = provider.GetRequiredService<Action<AzureQueueOptions<AccountMarker>>>();
var options = new AzureQueueOptions<AccountMarker>();
configure(options);

Console.WriteLine($"QueueResolved={queue is not null}");
Console.WriteLine($"QueueName={options.QueueName}");
Console.WriteLine($"ConnectionString={options.ConnectionString}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="730bcd27d728706208bd13d7"><a href="~/run-actions/730bcd27d728706208bd13d7/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/730bcd27d728706208bd13d7/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
