---
uid: Savvyio.Messaging.MessageAsyncEnumerableOptions`1
example:
- *content
---
`MessageAsyncEnumerableOptions<T>` configures the per-message and end-of-sequence callbacks used by `MessageAsyncEnumerable<T>`. The example assigns both callbacks, validates the options, and prints the callback and property bag state.

```csharp
// Program.cs
using System;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Messaging;

var options = new MessageAsyncEnumerableOptions<CreateOrderCommand>
{
    MessageCallback = message => message.AcknowledgeAsync(),
    AcknowledgedPropertiesCallback = acknowledged => Task.CompletedTask
};
options.ValidateOptions();

Console.WriteLine($"HasMessageCallback={options.MessageCallback is not null}");
Console.WriteLine($"HasAcknowledgedCallback={options.AcknowledgedPropertiesCallback is not null}");
Console.WriteLine($"AcknowledgedProperties={options.AcknowledgedProperties.Count}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="91e5453775b9b08f39cb0df2"><a href="~/run-actions/91e5453775b9b08f39cb0df2/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/91e5453775b9b08f39cb0df2/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
