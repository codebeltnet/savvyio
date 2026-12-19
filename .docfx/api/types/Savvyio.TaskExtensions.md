---
uid: Savvyio.TaskExtensions
example:
- *content
---
`SingleOrDefaultAsync` awaits a sequence task and returns its only element, or null when the sequence is empty. The example awaits single-element and empty sequences and prints both outcomes.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Savvyio;

var single = await Task.FromResult<IEnumerable<OrderProjection>>(new[] { new OrderProjection("ORD-42") }).SingleOrDefaultAsync();
var empty = await Task.FromResult<IEnumerable<OrderProjection>>(Array.Empty<OrderProjection>()).SingleOrDefaultAsync();

Console.WriteLine($"Single={single?.OrderId}");
Console.WriteLine($"EmptyIsNull={empty is null}");

public sealed record OrderProjection(string OrderId);
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="6ed4e25e0f9d5ea59ea0965e"><a href="~/run-actions/6ed4e25e0f9d5ea59ea0965e/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/6ed4e25e0f9d5ea59ea0965e/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
