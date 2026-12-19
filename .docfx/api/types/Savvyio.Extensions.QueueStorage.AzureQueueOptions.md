---
uid: Savvyio.Extensions.QueueStorage.AzureQueueOptions
example:
- *content
---
`AzureQueueOptions` configures an Azure Storage Queue client using either a connection string or a storage account name. The example validates both credential configurations and prints the configured queue names.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.QueueStorage;

var connectionOptions = new AzureQueueOptions
{
    ConnectionString = "UseDevelopmentStorage=true",
    QueueName = "account-commands"
};
connectionOptions.ValidateOptions();

var accountOptions = new AzureQueueOptions
{
    StorageAccountName = "mystorageaccount",
    QueueName = "account-events"
};
accountOptions.ValidateOptions();

Console.WriteLine($"ConnectionQueue={connectionOptions.QueueName}");
Console.WriteLine($"AccountQueue={accountOptions.QueueName}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="c5d805588109f568753fd89d"><a href="~/run-actions/c5d805588109f568753fd89d/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c5d805588109f568753fd89d/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
