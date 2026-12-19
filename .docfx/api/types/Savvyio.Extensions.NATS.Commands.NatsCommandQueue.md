---
uid: Savvyio.Extensions.NATS.Commands.NatsCommandQueue
example:
- *content
---
`NatsCommandQueue` publishes and receives `IMessage<ICommand>` envelopes through NATS JetStream. The example configures stream and consumer options, constructs the queue with a `JsonMarshaller`, and verifies its command channel assignment.

```csharp
// Program.cs
using System;
using Savvyio.Commands;
using Savvyio.Extensions.NATS.Commands;
using Savvyio.Extensions.Text.Json;
using Savvyio.Messaging;

var options = new NatsCommandQueueOptions
{
    NatsUrl = new Uri("nats://localhost:4222"),
    Subject = "account-commands",
    StreamName = "savvyio-commands",
    ConsumerName = "account-command-consumer",
    AutoAcknowledge = true
};
var queue = new NatsCommandQueue(new JsonMarshaller(), options);
IPointToPointChannel<ICommand> channel = queue;

Console.WriteLine($"Subject={options.Subject}");
Console.WriteLine($"Stream={options.StreamName}");
Console.WriteLine($"Channel={channel is not null}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="44231426043cd447de4bc336"><a href="~/run-actions/44231426043cd447de4bc336/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/44231426043cd447de4bc336/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->



