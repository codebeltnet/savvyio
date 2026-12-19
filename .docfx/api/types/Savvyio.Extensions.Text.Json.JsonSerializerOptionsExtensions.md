---
uid: Savvyio.Extensions.Text.Json.JsonSerializerOptionsExtensions
example:
- *content
---
`Clone` copies `JsonSerializerOptions` and applies additional settings to the copy. The test clones camel-case options with indentation enabled, serializes an order document, and asserts the clone and source remain independent.

```csharp
using System.Text.Json;
using Savvyio.Extensions.Text.Json;
using Savvyio.Extensions.Text.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Text.Json;

public class JsonSerializerOptionsExtensionsTest
{
    [Fact]
    public void Clone_ShouldCopyOptionsAndApplySetupWithoutChangingSource()
    {
        var options = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase
        };
        options.Converters.Add(new DateTimeConverter());

        var clone = options.Clone(copy => copy.WriteIndented = true);
        var json = JsonSerializer.Serialize(new OrderDocument("ORD-42"), clone);

        Assert.NotSame(options, clone);
        Assert.Equal(JsonNamingPolicy.CamelCase, clone.PropertyNamingPolicy);
        Assert.True(clone.WriteIndented);
        Assert.False(options.WriteIndented);
        Assert.Single(clone.Converters);
        Assert.Single(options.Converters);
        Assert.Contains("\"id\": \"ORD-42\"", json);
        Assert.Contains("\n", json);
    }

    public sealed record OrderDocument(string Id);
}
```
