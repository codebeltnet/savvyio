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
<div class="docfx-run-actions" data-example-id="ea8da926c94527a164a444a9"><a href="~/run-actions/ea8da926c94527a164a444a9/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ea8da926c94527a164a444a9/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
