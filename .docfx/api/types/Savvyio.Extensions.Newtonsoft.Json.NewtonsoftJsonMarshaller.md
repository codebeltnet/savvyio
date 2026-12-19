---
uid: Savvyio.Extensions.Newtonsoft.Json.NewtonsoftJsonMarshaller
example:
- *content
---
`NewtonsoftJsonMarshaller` serializes and deserializes Savvy I/O requests through streams. The test creates an indented marshaller, serializes a `ShipOrderCommand`, deserializes it back through the marshaller, and asserts the restored order ID and indentation.

```csharp
using System;
using System.IO;
using Newtonsoft.Json;
using Savvyio;
using Savvyio.Extensions.Newtonsoft.Json;
using Xunit;

namespace Savvyio.Extensions.Newtonsoft.Json;

public class NewtonsoftJsonMarshallerTest
{
    [Fact]
    public void SerializeAndDeserialize_ShouldHonorConfiguredFormatting()
    {
        var marshaller = NewtonsoftJsonMarshaller.Create(options =>
        {
            options.Settings.Formatting = Formatting.Indented;
        });
        var command = new ShipOrderCommand("SO-42");

        using var serializeStream = marshaller.Serialize(command);
        using var reader = new StreamReader(serializeStream);
        var json = reader.ReadToEnd();
        using var deserializeStream = marshaller.Serialize(command);
        var roundTripped = marshaller.Deserialize<ShipOrderCommand>(deserializeStream);

        Assert.Equal("SO-42", roundTripped.OrderId);
        Assert.Contains(Environment.NewLine, json);
    }

    public sealed record ShipOrderCommand(string OrderId) : Request;
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2aed4b5e0edaf1f72b05e36f"><a href="~/run-actions/2aed4b5e0edaf1f72b05e36f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2aed4b5e0edaf1f72b05e36f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
