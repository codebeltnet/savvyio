---
uid: Savvyio.Extensions.DependencyInjection.Text.Json.ServiceCollectionExtensions
example:
- *content
---
Register `JsonMarshaller` in the DI container with `AddJsonMarshaller`. The example configures camel-case property names and indented output, resolves `IMarshaller`, serializes an order document, and asserts the configured JSON layout.

```csharp
using System.IO;
using System.Text.Json;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.Text.Json;
using Xunit;

namespace Savvyio.Extensions.DependencyInjection.Text.Json;

public class ServiceCollectionExtensionsTest
{
    [Fact]
    public void AddJsonMarshaller_ShouldSerializeWithConfiguredJsonLayout()
    {
        var services = new ServiceCollection();
        services.AddJsonMarshaller(options =>
        {
            options.Settings.PropertyNamingPolicy = JsonNamingPolicy.CamelCase;
            options.Settings.WriteIndented = true;
        });

        using var provider = services.BuildServiceProvider();
        var marshaller = provider.GetRequiredService<IMarshaller>();
        using var stream = marshaller.Serialize(new OrderDocument { Id = "ORD-42", Customer = "alice" });
        using var reader = new StreamReader(stream);
        var json = reader.ReadToEnd().Replace("\r\n", "\n").Trim();

        Assert.Equal("{\n  \"id\": \"ORD-42\",\n  \"customer\": \"alice\"\n}", json);
    }

    public sealed class OrderDocument
    {
        public string Id { get; set; } = string.Empty;

        public string Customer { get; set; } = string.Empty;
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="6897c6223012fa7d63a44fa1"><a href="~/run-actions/6897c6223012fa7d63a44fa1/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/6897c6223012fa7d63a44fa1/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
