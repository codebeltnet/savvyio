---
uid: Savvyio.Extensions.Dapper.DapperQueryOptions
example:
- *content
---
This example shows how `DapperQueryOptions` becomes a `CommandDefinition` that carries the SQL text, parameters, and timeout for one query.

```csharp
// Program.cs
using System;
using System.Data;
using Dapper;
using Savvyio.Extensions.Dapper;

var options = new DapperQueryOptions
{
    CommandText = "SELECT * FROM Orders WHERE Status = @Status",
    Parameters = new { Status = "Pending" },
    CommandTimeout = TimeSpan.FromSeconds(15),
    CommandType = CommandType.Text
};

CommandDefinition command = options;
Console.WriteLine($"CommandText={command.CommandText}");
Console.WriteLine($"CommandTimeout={command.CommandTimeout}");
Console.WriteLine($"CommandType={command.CommandType}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="1d0f27dc69874a971a79dcb5"><a href="~/run-actions/1d0f27dc69874a971a79dcb5/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/1d0f27dc69874a971a79dcb5/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
