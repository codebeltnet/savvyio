---
uid: Savvyio.Domain.EventSourcing.TracedDomainEventExtensions
example:
- *content
---
Use `TracedDomainEventExtensions` to set and read back the aggregate version and member type on a `ITracedDomainEvent`. Call `SetAggregateVersion` when recording the event and `GetAggregateVersion` when replaying the aggregate stream.

```csharp
// Program.cs
using System;
using Savvyio.Domain.EventSourcing;

var e = new AccountStateCapturedEvent("ACC-42")
    .SetAggregateVersion(7);
e.Metadata[Savvyio.MetadataDictionary.MemberType] = typeof(AccountStateCapturedEvent).FullName;

Console.WriteLine($"Version={e.GetAggregateVersion<AccountStateCapturedEvent>()}");
Console.WriteLine($"MemberType={e.GetMemberType<AccountStateCapturedEvent>()}");

public sealed record AccountStateCapturedEvent(string AccountId) : Savvyio.Request, ITracedDomainEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="22d8da7801ad9f98b65856dc"><a href="~/run-actions/22d8da7801ad9f98b65856dc/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/22d8da7801ad9f98b65856dc/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


