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
