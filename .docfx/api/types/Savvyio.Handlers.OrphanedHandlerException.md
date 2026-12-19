---
uid: Savvyio.Handlers.OrphanedHandlerException
example:
- *content
---
`OrphanedHandlerException.Create` builds the dispatcher exception raised when no handler matches a request. The example creates the exception for an unhandled command, catches it, and prints the parameter name and diagnostic message.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Commands;
using Savvyio.Handlers;

var request = new PlaceOrderCommand("ORD-42");
try
{
    throw OrphanedHandlerException.Create<ICommand, ICommandHandler>(request, nameof(request));
}
catch (OrphanedHandlerException exception)
{
    Console.WriteLine($"Parameter={exception.ParamName}");
    Console.WriteLine($"Message={exception.Message}");
}

public sealed record PlaceOrderCommand(string OrderId) : Request, ICommand;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="c96b5bfaeea38126660e879e"><a href="~/run-actions/c96b5bfaeea38126660e879e/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c96b5bfaeea38126660e879e/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


