---
uid: Savvyio.Extensions.Newtonsoft.Json.JsonConverterExtensions
example:
- *content
---
`JsonConverterExtensions` adds the Savvy I/O-aware converters to a Newtonsoft.Json converter collection through chained calls. The example registers all six converters, serializes a message envelope with a command payload, and confirms the converter count and serialized payload.

```csharp
// Program.cs
using System.Globalization;
using System.Linq;
using System;
using Newtonsoft.Json;
using Savvyio.Extensions.Newtonsoft.Json;
using Savvyio.Messaging;
using Savvyio;

var settings = new JsonSerializerSettings();
settings.Converters
    .AddMetadataDictionaryConverter()
    .AddMessageConverter()
    .AddRequestConverter()
    .AddSingleValueObjectConverter()
    .AddValueObjectConverter()
    .AddAggregateRootConverter<Guid>();
var message = new Message<PublishOrderCommand>(
    "msg-001",
    new Uri("urn:orders"),
    nameof(PublishOrderCommand),
    new PublishOrderCommand("SO-42"),
    new DateTime(2026, 1, 2, 3, 4, 5, DateTimeKind.Utc));
var json = JsonConvert.SerializeObject(message, settings);

Console.WriteLine(Convert.ToString(settings.Converters.Count, CultureInfo.InvariantCulture));
Console.WriteLine(json);

public sealed record PublishOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="3e74ab04a8201ca3e5fa5735"><a href="~/run-actions/3e74ab04a8201ca3e5fa5735/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3e74ab04a8201ca3e5fa5735/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

