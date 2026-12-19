---
uid: Savvyio.Extensions.NATS.NatsMessageOptions
example:
- *content
---
`NatsMessageOptions` holds the NATS server URL and subject shared by NATS queues and event buses. The example sets both values, validates the options, and prints the configured endpoint and subject.

```csharp
// Program.cs
using System;
using Savvyio.Extensions.NATS;

var options = new NatsMessageOptions
{
    NatsUrl = new Uri("nats://localhost:4222"),
    Subject = "account-commands"
};
options.ValidateOptions();

Console.WriteLine($"NatsUrl={options.NatsUrl}");
Console.WriteLine($"Subject={options.Subject}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="efb3e3b33f2f5aac78ce59a0"><a href="~/run-actions/efb3e3b33f2f5aac78ce59a0/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/efb3e3b33f2f5aac78ce59a0/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
