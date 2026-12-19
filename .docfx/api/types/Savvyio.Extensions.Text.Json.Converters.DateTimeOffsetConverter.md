---
uid: Savvyio.Extensions.Text.Json.Converters.DateTimeOffsetConverter
example:
- *content
---
`DateTimeOffsetConverter` writes and reads offset-aware timestamps in round-trip ISO8601 format. The test uses the converter to write a timestamp with a two-hour offset and read it back, asserting the payload and restored value.

```csharp
using System;
using System.IO;
using System.Text;
using System.Text.Json;
using Savvyio.Extensions.Text.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Text.Json.Converters;

public class DateTimeOffsetConverterTest
{
    [Fact]
    public void DateTimeOffsetConverter_ShouldRoundTripOffsetAwareTimestamp()
    {
        var converter = new DateTimeOffsetConverter();
        var options = new JsonSerializerOptions();
        var scheduledAt = new DateTimeOffset(2026, 3, 15, 9, 30, 0, TimeSpan.FromHours(2));
        using var stream = new MemoryStream();
        using (var writer = new Utf8JsonWriter(stream))
        {
            converter.Write(writer, scheduledAt, options);
        }
        var json = Encoding.UTF8.GetString(stream.ToArray());
        var reader = new Utf8JsonReader(stream.ToArray());
        reader.Read();

        var restored = converter.Read(ref reader, typeof(DateTimeOffset), options);
        using var document = JsonDocument.Parse(json);

        Assert.Equal("2026-03-15T09:30:00.0000000+02:00", document.RootElement.GetString());
        Assert.Equal(scheduledAt, restored);
    }
}
```
