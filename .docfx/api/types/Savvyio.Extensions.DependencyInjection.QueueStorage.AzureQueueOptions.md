---
uid: Savvyio.Extensions.DependencyInjection.QueueStorage.AzureQueueOptions`1
example:
- *content
---
`AzureQueueOptions<TMarker>` configured via `AddAzureCommandQueue` or `AddAzureEventBus` controls the Azure Storage connection and queue name used by the registered service. The example sets a development storage connection string and queue name, validates the options, and prints the configured values and the Azure Queue Storage message limit.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.DependencyInjection.QueueStorage;

var options = new AzureQueueOptions<AccountMarker>
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-commands"
};
options.ValidateOptions();

Console.WriteLine($"QueueName={options.QueueName}");
Console.WriteLine($"ConnectionString={options.ConnectionString}");
Console.WriteLine($"MaxNumberOfMessages={Savvyio.Extensions.QueueStorage.AzureQueueOptions.MaxNumberOfMessages}");

public sealed class AccountMarker { }
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="d6f2365d6b8f89510504e667"><a href="~/run-actions/d6f2365d6b8f89510504e667/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/d6f2365d6b8f89510504e667/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
