---
uid: Savvyio.MetadataFactory
example:
- *content
---
`MetadataFactory` sets and reads arbitrary metadata entries on models that implement `IMetadata`. The example stores a tenant value on a command and prints the retrieved value and metadata count.

```csharp
// Program.cs
using System;
using Savvyio;

var command = new CreateOrderCommand("ORD-42");
MetadataFactory.Set(command, "tenant", "eu-west");
var tenant = (string)MetadataFactory.Get(command, "tenant");

Console.WriteLine($"Tenant={tenant}");
Console.WriteLine($"MetadataCount={command.Metadata.Count}");

public sealed record CreateOrderCommand(string OrderId) : Request;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="560402ae943f45269f92004e"><a href="~/run-actions/560402ae943f45269f92004e/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/560402ae943f45269f92004e/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
