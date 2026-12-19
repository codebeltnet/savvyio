---
uid: Savvyio.Extensions.QueueStorage.EventDriven.AzureEventBusOptions
example:
- *content
---
`AzureEventBusOptions` configures the Event Grid topic endpoint and authentication used by `AzureEventBus`. The example sets a topic endpoint, validates the options, and prints the endpoint and credential availability.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.QueueStorage.EventDriven;

var options = new AzureEventBusOptions
{
    TopicEndpoint = new Uri("https://orders.westeurope-1.eventgrid.azure.net/api/events")
};
options.ValidateOptions();

Console.WriteLine($"TopicEndpoint={options.TopicEndpoint}");
Console.WriteLine($"HasCredential={options.Credential is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="740ea79c1d0e8e4df95d4169"><a href="~/run-actions/740ea79c1d0e8e4df95d4169/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/740ea79c1d0e8e4df95d4169/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

