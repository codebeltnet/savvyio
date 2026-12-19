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
<div class="docfx-run-actions" data-example-id="ab3a3167e95229d49d084b17"><a href="~/run-actions/ab3a3167e95229d49d084b17/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ab3a3167e95229d49d084b17/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
