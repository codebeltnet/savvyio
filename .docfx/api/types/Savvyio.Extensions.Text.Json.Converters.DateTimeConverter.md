---
uid: Savvyio.Extensions.Text.Json.Converters.DateTimeConverter
example:
- *content
---
`DateTimeConverter` serializes `DateTime` values in round-trip ISO8601 format. The test registers the converter, serializes a scheduling window, and asserts the ISO8601 payload and restored timestamp.

```csharp
using System;
using System.Text.Json;
using Savvyio.Extensions.Text.Json.Converters;
using Xunit;

namespace Savvyio.Extensions.Text.Json.Converters;

public class DateTimeConverterTest
{
    [Fact]
    public void DateTimeConverter_ShouldRoundTripIso8601Timestamp()
    {
        var options = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase
        };
        options.Converters.Add(new DateTimeConverter());
        var window = new SchedulingWindow(new DateTime(2026, 3, 15, 9, 30, 0, DateTimeKind.Utc));

        var json = JsonSerializer.Serialize(window, options);
        var restored = JsonSerializer.Deserialize<SchedulingWindow>(json, options);

        Assert.Contains("2026-03-15T09:30:00.0000000Z", json);
        Assert.NotNull(restored);
        Assert.Equal(window.StartsAt, restored!.StartsAt);
    }

    public sealed record SchedulingWindow(DateTime StartsAt);
}
```
