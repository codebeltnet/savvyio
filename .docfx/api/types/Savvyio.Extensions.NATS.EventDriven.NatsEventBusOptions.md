---
uid: Savvyio.Extensions.NATS.EventDriven.NatsEventBusOptions
example:
- *content
---
`NatsEventBusOptions` configures the NATS server URL and subject for integration event delivery. The example sets both values, validates the options, and prints the configured endpoint and subject.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.NATS.EventDriven;

var options = new NatsEventBusOptions
{
    NatsUrl = new Uri("nats://localhost:4222"),
    Subject = "integration-events"
};
options.ValidateOptions();

Console.WriteLine($"NatsUrl={options.NatsUrl}");
Console.WriteLine($"Subject={options.Subject}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="86cafdfcf0236176d5f7187a"><a href="~/run-actions/86cafdfcf0236176d5f7187a/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/86cafdfcf0236176d5f7187a/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

