---
uid: Savvyio.Extensions.DependencyInjection.ServiceProviderExtensions
example:
- *content
---
`WriteHandlerDiscoveriesToLog<TCategoryName>` resolves `IHandlerServicesDescriptor` from the service provider and writes the handler discovery report to the named logger. The example registers a capturing logger, calls `WriteHandlerDiscoveriesToLog`, and shows that the discovery report was logged.

```csharp
// Program.cs
using System;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;
using Savvyio.Extensions.DependencyInjection;

var services = new ServiceCollection();
services.AddSavvyIO(options => options.EnableHandlerServicesDescriptor());
services.AddHandlerServicesDescriptor();
var logger = new CapturingLogger();
services.AddSingleton<ILogger<HandlerDiscoveryLogCategory>>(logger);

using var provider = services.BuildServiceProvider();
provider.WriteHandlerDiscoveriesToLog<HandlerDiscoveryLogCategory>();

Console.WriteLine($"Logged={logger.LastMessage is not null}");

public sealed class HandlerDiscoveryLogCategory { }

public sealed class CapturingLogger : ILogger<HandlerDiscoveryLogCategory>
{
    public string LastMessage { get; private set; }

    public IDisposable BeginScope<TState>(TState state) where TState : notnull => null;

    public bool IsEnabled(LogLevel logLevel) => true;

    public void Log<TState>(LogLevel logLevel, EventId eventId, TState state, Exception exception, Func<TState, Exception, string> formatter)
    {
        LastMessage = formatter(state, exception);
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="d2c41943d689be3ef12798a0"><a href="~/run-actions/d2c41943d689be3ef12798a0/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/d2c41943d689be3ef12798a0/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

