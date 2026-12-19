---
uid: Savvyio.Domain.DomainException
example:
- *content
---
Throw a `DomainException` when a domain invariant is violated to surface a domain-meaningful error that the application layer can map to an appropriate response.

```csharp
// Program.cs
using System;
using Savvyio.Domain;

try
{
    EnsurePositiveQuantity(0);
}
catch (DomainException exception)
{
    Console.WriteLine($"Domain violation: {exception.Message}");
}

static void EnsurePositiveQuantity(int quantity)
{
    if (quantity <= 0) { throw new DomainException("Order quantity must be greater than zero."); }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="de56d5c535cda26f0cffabd7"><a href="~/run-actions/de56d5c535cda26f0cffabd7/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/de56d5c535cda26f0cffabd7/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

