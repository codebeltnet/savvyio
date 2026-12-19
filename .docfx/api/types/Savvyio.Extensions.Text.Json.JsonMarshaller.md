---
uid: Savvyio.Extensions.Text.Json.JsonMarshaller
example:
- *content
---
`JsonMarshaller` serializes and deserializes Savvy I/O requests with System.Text.Json. The example creates an indented camel-case marshaller, serializes a ship-order command, deserializes it back, and confirms the JSON layout and restored order ID.

```csharp
// Program.cs
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Text;
using System.Threading.Tasks;
using System;
using Savvyio.Extensions.Text.Json;
using Savvyio;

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

Console.WriteLine(json);
Console.WriteLine(json);
Console.WriteLine(Convert.ToString(restored.OrderId, CultureInfo.InvariantCulture));

public sealed record ShipOrderCommand(string OrderId) : IRequest;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1e411b80b961b38812a31143"><a href="~/run-actions/1e411b80b961b38812a31143/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1e411b80b961b38812a31143/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
