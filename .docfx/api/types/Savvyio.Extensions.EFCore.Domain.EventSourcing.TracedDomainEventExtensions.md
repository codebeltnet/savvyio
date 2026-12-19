---
uid: Savvyio.Extensions.EFCore.Domain.EventSourcing.TracedDomainEventExtensions
example:
- *content
---
`ToByteArray` serializes a traced domain event with the supplied marshaller. The test serializes an order event and asserts that the payload is non-empty and contains the serialized order number.

```csharp
using System.Text;
using Savvyio.Domain.EventSourcing;
using Savvyio.Extensions.EFCore.Domain.EventSourcing;
using Savvyio.Extensions.Text.Json;
using Xunit;

namespace Savvyio.Extensions.EFCore.Domain.EventSourcing;

public class TracedDomainEventExtensionsTest
{
    [Fact]
    public void ToByteArray_ShouldSerializeTracedDomainEventPayload()
    {
        var domainEvent = new OrderPlaced("PO-9001");
        var payload = domainEvent.ToByteArray(new JsonMarshaller());

        Assert.NotEmpty(payload);
        Assert.Contains("PO-9001", Encoding.UTF8.GetString(payload));
    }

    public sealed record OrderPlaced(string OrderNumber) : TracedDomainEvent;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="dd6542541a9508aababcdff7"><a href="~/run-actions/dd6542541a9508aababcdff7/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/dd6542541a9508aababcdff7/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
