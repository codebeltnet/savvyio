---
uid: Savvyio.Extensions.Text.Json.Converters.MetadataDictionaryConverter
example:
- *content
---
`MetadataDictionaryConverter` serializes and deserializes `IMetadataDictionary` values used across commands and events. The test round-trips tenant and attempt metadata and asserts the restored values.

```csharp
using System.Text.Json;
using Savvyio;
using Savvyio.Extensions.Text.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Text.Json.Converters;

public class MetadataDictionaryConverterTest
{
    [Fact]
    public void MetadataDictionaryConverter_ShouldRoundTripMetadataValues()
    {
        var options = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase
        };
        options.Converters.Add(new MetadataDictionaryConverter());
        IMetadataDictionary metadata = new MetadataDictionary
        {
            ["tenant"] = "northwind",
            ["attempts"] = 3L
        };

        var json = JsonSerializer.Serialize(metadata, options);
        var restored = JsonSerializer.Deserialize<IMetadataDictionary>(json, options);

        Assert.Contains("\"tenant\":\"northwind\"", json);
        Assert.NotNull(restored);
        Assert.Equal("northwind", restored!["tenant"]);
        Assert.Equal(3L, restored["attempts"]);
    }
}
```
