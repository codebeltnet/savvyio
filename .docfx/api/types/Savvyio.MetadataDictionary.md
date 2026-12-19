---
uid: Savvyio.MetadataDictionary
example:
- *content
---
`MetadataDictionary` stores case-insensitive metadata with canonicalized names for reserved keys. The example stores a lowercase correlation ID and a tenant value, then prints the canonical lookup and tenant value.

```csharp
// Program.cs
using System;
using Savvyio;

var metadata = new MetadataDictionary
{
    ["correlationid"] = "corr-42",
    ["tenant"] = "north-europe"
};
var hasCorrelationId = metadata.ContainsKey(MetadataDictionary.CorrelationId);

Console.WriteLine($"HasCorrelationId={hasCorrelationId}");
Console.WriteLine($"CorrelationId={metadata[MetadataDictionary.CorrelationId]}");
Console.WriteLine($"Tenant={metadata["tenant"]}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="9d435064c99b318f9190fd81"><a href="~/run-actions/9d435064c99b318f9190fd81/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/9d435064c99b318f9190fd81/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
