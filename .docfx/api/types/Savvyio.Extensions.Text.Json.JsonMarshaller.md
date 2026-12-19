---
uid: Savvyio.Extensions.Text.Json.JsonMarshaller
example:
- *content
---
`JsonMarshaller` serializes and deserializes Savvy I/O requests with System.Text.Json. The test creates an indented camel-case marshaller, serializes a ship-order command, deserializes it back, and asserts the JSON layout and restored order ID.

```csharp
using System;
using System.IO;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;
using Savvyio;
using Savvyio.Extensions.Text.Json;
using Xunit;

namespace Savvyio.Extensions.Text.Json;

public class JsonMarshallerTest
{
    [Fact]
    public async Task Create_ShouldSerializeAndDeserializeWithConfiguredJsonFormatting()
    {
        var marshaller = JsonMarshaller.Create(options =>
        {
            options.Settings.PropertyNamingPolicy = JsonNamingPolicy.CamelCase;
            options.Settings.WriteIndented = true;
        });
        using var stream = marshaller.Serialize(new ShipOrderCommand("SO-42"));
        using var reader = new StreamReader(stream, Encoding.UTF8, detectEncodingFromByteOrderMarks: false, bufferSize: 1024, leaveOpen: true);
        var json = await reader.ReadToEndAsync();
        stream.Position = 0;

        var restored = marshaller.Deserialize<ShipOrderCommand>(stream);

        Assert.Contains("\"orderId\": \"SO-42\"", json);
        Assert.Contains("\n", json);
        Assert.Equal("SO-42", restored.OrderId);
    }

    public sealed record ShipOrderCommand(string OrderId) : IRequest;
}
```
