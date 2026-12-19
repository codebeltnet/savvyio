---
uid: Savvyio.EventDriven.IntegrationEventExtensions
example:
- *content
---
Use `IntegrationEventExtensions` to read the event ID, timestamp, and member type from an integration event's metadata before publishing it to another subsystem.

```csharp
// Program.cs
using System;
using Savvyio.EventDriven;

var e = new MemberCreatedEvent("MEM-42");
Savvyio.MetadataExtensions.SetEventId(e, "evt-42");
Savvyio.MetadataExtensions.SetTimestamp(e, new DateTime(2026, 7, 1, 0, 0, 0, DateTimeKind.Utc));
e.Metadata[Savvyio.MetadataDictionary.MemberType] = "MemberCreatedEvent";

Console.WriteLine($"EventId={e.GetEventId<MemberCreatedEvent>()}");
Console.WriteLine($"Timestamp={e.GetTimestamp<MemberCreatedEvent>():O}");
Console.WriteLine($"MemberType={e.GetMemberType<MemberCreatedEvent>()}");

public sealed record MemberCreatedEvent(string MemberId) : IntegrationEvent;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="f6031e5157678cc3f67243e8"><a href="~/run-actions/f6031e5157678cc3f67243e8/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/f6031e5157678cc3f67243e8/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->


