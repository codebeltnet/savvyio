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
<div class="docfx-run-actions" data-example-id="56b29e960b2e05a452d8e77c"><a href="~/run-actions/56b29e960b2e05a452d8e77c/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/56b29e960b2e05a452d8e77c/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

