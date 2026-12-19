---
uid: Savvyio.HandlerServiceTypeImplementationDelegatesModel
example:
- *content
---
`HandlerServiceTypeImplementationDelegatesModel` names a request type and its handler delegate method in a discovery report. The example creates an entry, whose toString is used by `HandlerServicesDescriptor`, and prints its request and handler fields.

```csharp
// Program.cs
using System;
using Savvyio;

var entry = new HandlerServiceTypeImplementationDelegatesModel(nameof(CreateOrderCommand), "RegisterDelegates");

Console.WriteLine($"Request={entry.Type}");
Console.WriteLine($"Handler={entry.Handler}");

public sealed record CreateOrderCommand(string OrderId);
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="9840ce6006023ce3fab6ac57"><a href="~/run-actions/9840ce6006023ce3fab6ac57/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/9840ce6006023ce3fab6ac57/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

