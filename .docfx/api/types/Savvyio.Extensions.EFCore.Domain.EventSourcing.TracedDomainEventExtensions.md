---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.TracedDomainEventExtensions
example:
- *content
---
`TracedDomainEventExtensions.ToByteArray` serializes an `ITracedDomainEvent` to a raw byte array using the supplied marshaller, matching the format stored in the EF Core event-store table. The example serializes an order event with `JsonMarshaller` and shows that the payload contains the order number.

```csharp
// Program.cs
using System;
using System.Text;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.Text.Json;

var domainEvent = new OrderPlaced("PO-9001");
var payload = domainEvent.ToByteArray(new JsonMarshaller());

Console.WriteLine($"HasPayload={payload.Length > 0}");
Console.WriteLine($"ContainsOrderNumber={Encoding.UTF8.GetString(payload).Contains("PO-9001")}");

public sealed record OrderPlaced(string OrderNumber) : TracedDomainEvent;
```
