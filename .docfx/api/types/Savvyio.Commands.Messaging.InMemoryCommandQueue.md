---
uid: Savvyio.Commands.Messaging.InMemoryCommandQueue
example:
- *content
---
The following example shows how to enqueue command messages and drain them from `InMemoryCommandQueue` in a test-friendly workflow.

```csharp
// Program.cs
using System;
using Savvyio.Commands;
using Savvyio.Commands.Messaging;
using Savvyio.Messaging;

var queue = new InMemoryCommandQueue();
IMessage<ICommand>[] messages =
{
    new CreateInvoiceQueueCommand("INV-42").ToMessage(new Uri("https://api.example.com/commands/invoices"), nameof(CreateInvoiceQueueCommand)),
    new CreateInvoiceQueueCommand("INV-43").ToMessage(new Uri("https://api.example.com/commands/invoices"), nameof(CreateInvoiceQueueCommand))
};

await queue.SendAsync(messages);

await foreach (var message in queue.ReceiveAsync())
{
    if (message.Data is CreateInvoiceQueueCommand command)
    {
        Console.WriteLine($"{message.Type}: {command.InvoiceId} from {message.Source}");
    }
}

public sealed record CreateInvoiceQueueCommand(string InvoiceId) : Command;
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="2c850d9d7d2adea09ceff9d5"><a href="~/run-actions/2c850d9d7d2adea09ceff9d5/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/2c850d9d7d2adea09ceff9d5/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
