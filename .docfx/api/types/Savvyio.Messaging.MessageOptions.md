---
uid: Savvyio.Messaging.MessageOptions
example:
- *content
---
`MessageOptions` configures the message identifier and UTC timestamp used when creating messages. The example sets both values, validates the options, and prints the configured identifier and timestamp.

```csharp
// Program.cs
using System;
using Savvyio.Messaging;

var options = new MessageOptions
{
    MessageId = "msg-42",
    Time = new DateTime(2026, 7, 1, 0, 0, 0, DateTimeKind.Utc)
};
options.ValidateOptions();

Console.WriteLine($"MessageId={options.MessageId}");
Console.WriteLine($"Time={options.Time.Value:O}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="96ff4c31f5afd8ac768ae428"><a href="~/run-actions/96ff4c31f5afd8ac768ae428/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/96ff4c31f5afd8ac768ae428/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
