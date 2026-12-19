---
uid: Savvyio.MetadataExtensions
example:
- *content
---
`MetadataExtensions` sets and reads tracing metadata such as correlation, causation, request, event, member type, timestamp, and custom tenant values. The example enriches a command, merges parent metadata, and prints the resulting values.

```csharp
// Program.cs
using System;
using Savvyio;

var parent = new CreateOrderCommand("ORD-41").SetCorrelationId("corr-41").SaveMetadata("tenant", "eu-west");
var command = new CreateOrderCommand("ORD-42")
    .SetCorrelationId("corr-42")
    .SetCausationId("checkout")
    .SetRequestId("req-42")
    .SetEventId("evt-42")
    .SetMemberType(typeof(CreateOrderCommand))
    .SetTimestamp(new DateTime(2026, 7, 1, 0, 0, 0, DateTimeKind.Utc))
    .MergeMetadata(parent);

Console.WriteLine($"CorrelationId={command.GetCorrelationId()}");
Console.WriteLine($"CausationId={command.GetCausationId()}");
Console.WriteLine($"RequestId={command.GetRequestId()}");
Console.WriteLine($"EventId={MetadataFactory.Get(command, MetadataDictionary.EventId)}");
Console.WriteLine($"Tenant={command.Metadata["tenant"]}");
Console.WriteLine($"MemberTypeMatches={command.GetMemberType().Contains(nameof(CreateOrderCommand))}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="497d01fd357f1c528d28f6dd"><a href="~/run-actions/497d01fd357f1c528d28f6dd/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/497d01fd357f1c528d28f6dd/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
