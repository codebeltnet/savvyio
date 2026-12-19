---
uid: Savvyio.Messaging.SubscribeAsyncOptions
example:
- *content
---
`SubscribeAsyncOptions` configures subscriber behavior when a cancellation token has been requested. The example enables `ThrowIfCancellationWasRequested` and prints the configured value.

```csharp
// Program.cs
using System;
using Savvyio.Messaging;

var options = new SubscribeAsyncOptions
{
    ThrowIfCancellationWasRequested = true
};

Console.WriteLine($"ThrowIfCancellationWasRequested={options.ThrowIfCancellationWasRequested}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="83b2747d4c141fe606bbf274"><a href="~/run-actions/83b2747d4c141fe606bbf274/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/83b2747d4c141fe606bbf274/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
