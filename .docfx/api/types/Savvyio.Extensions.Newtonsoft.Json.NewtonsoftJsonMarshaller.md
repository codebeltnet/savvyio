---
uid: Savvyio.Extensions.Newtonsoft.Json.NewtonsoftJsonMarshaller
example:
- *content
---
`NewtonsoftJsonMarshaller` serializes and deserializes Savvy I/O requests through streams. The example creates an indented marshaller, serializes a `ShipOrderCommand`, deserializes it back through the marshaller, and confirms the restored order ID and indentation.

```csharp
// Program.cs
using System.Globalization;
using System.IO;
using System.Linq;
using System;
using Newtonsoft.Json;
using Savvyio.Extensions.Newtonsoft.Json;
using Savvyio;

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

Console.WriteLine(Convert.ToString(roundTripped.OrderId, CultureInfo.InvariantCulture));
Console.WriteLine(json);

public sealed record ShipOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="c5e73696cdd856e624de186f"><a href="~/run-actions/c5e73696cdd856e624de186f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/c5e73696cdd856e624de186f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
