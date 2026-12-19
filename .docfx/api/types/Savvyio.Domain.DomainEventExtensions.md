---
uid: Savvyio.Domain.DomainEventExtensions
example:
- *content
---
This example shows how to stamp a domain event with envelope metadata and read the event identifier and timestamp later.

```csharp
// Program.cs
using System;
using Savvyio;
using Savvyio.Domain;

var e = new AccountOpenedEvent("ACC-42")
    .SetEventId("evt-42")
    .SetTimestamp(new DateTime(2026, 7, 1, 0, 0, 0, DateTimeKind.Utc));

Console.WriteLine($"EventId={e.GetEventId()}");
Console.WriteLine($"Timestamp={e.GetTimestamp():O}");

public sealed record AccountOpenedEvent(string AccountId) : Request, IDomainEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="cde76dcc341c33fac53c64a1"><a href="~/run-actions/cde76dcc341c33fac53c64a1/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/cde76dcc341c33fac53c64a1/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
