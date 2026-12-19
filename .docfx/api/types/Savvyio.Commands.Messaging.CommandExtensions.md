---
uid: Savvyio.Commands.Messaging.CommandExtensions
example:
- *content
---
The following example shows how to wrap a command in a transport-ready `Message<T>` by calling `ToMessage`.

```csharp
// Program.cs
using System;
using Savvyio.Commands;
using Savvyio.Commands.Messaging;
using Savvyio.Messaging;

var command = new CreateInvoiceCommandMessage("INV-42");
IMessage<CreateInvoiceCommandMessage> message = command.ToMessage(
    new Uri("https://api.example.com/commands/invoices"),
    nameof(CreateInvoiceCommandMessage),
    options => options.MessageId = "msg-invoice-42");

Console.WriteLine($"Id={message.Id}");
Console.WriteLine($"Type={message.Type}");
Console.WriteLine($"Source={message.Source}");
Console.WriteLine($"Payload={message.Data.InvoiceId}");

public sealed record CreateInvoiceCommandMessage(string InvoiceId) : Command;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="38201c32d1b12eaed8286810"><a href="~/run-actions/38201c32d1b12eaed8286810/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/38201c32d1b12eaed8286810/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
