---
uid: Savvyio.Extensions.DependencyInjection.Data.ServiceCollectionExtensions
example:
- *content
---
Register a custom data source and persistent data store with `AddDataStore` for application read and write models. The example registers an in-memory data source and an order-data store, then resolves `IPersistentDataStore<OrderDocument, AsyncOptions>` to store and read back an order document.

```csharp
// Program.cs
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Cuemon.Threading;
using Microsoft.Extensions.DependencyInjection;
using Savvyio;
using Savvyio.Extensions.DependencyInjection.Data;

var services = new ServiceCollection();
Savvyio.Extensions.DependencyInjection.ServiceCollectionExtensions.AddDataSource<InMemoryDataSource>(services);
services.AddDataStore<OrderDataStore, OrderDocument>();

using var provider = services.BuildServiceProvider();
var store = provider.GetRequiredService<Savvyio.Data.IPersistentDataStore<OrderDocument, AsyncOptions>>();
await store.CreateAsync(new OrderDocument { Id = "ORD-42" });
var found = await store.GetByIdAsync("ORD-42");

Console.WriteLine($"Stored={found?.Id}");
Console.WriteLine($"Count={(await store.FindAllAsync()).Count()}");

public sealed class InMemoryDataSource : Savvyio.IDataSource { }

public sealed class OrderDocument
{
    public string Id { get; init; } = string.Empty;
}

public sealed class OrderDataStore : Savvyio.Data.IPersistentDataStore<OrderDocument, AsyncOptions>
{
    private readonly Dictionary<string, OrderDocument> _documents = new();

    public OrderDataStore(Savvyio.IDataSource dataSource) { }

    public Task CreateAsync(OrderDocument dto, Action<AsyncOptions> setup = null)
    {
        _documents[dto.Id] = dto;
        return Task.CompletedTask;
    }

    public Task UpdateAsync(OrderDocument dto, Action<AsyncOptions> setup = null)
    {
        _documents[dto.Id] = dto;
        return Task.CompletedTask;
    }

    public Task DeleteAsync(OrderDocument dto, Action<AsyncOptions> setup = null)
    {
        _documents.Remove(dto.Id);
        return Task.CompletedTask;
    }

    public Task<IEnumerable<OrderDocument>> FindAllAsync(Action<AsyncOptions> setup = null)
    {
        return Task.FromResult<IEnumerable<OrderDocument>>(new List<OrderDocument>(_documents.Values));
    }

    public Task<OrderDocument> FindAsync(Action<AsyncOptions> setup = null)
    {
        foreach (var document in _documents.Values) return Task.FromResult(document);
        return Task.FromResult<OrderDocument>(null);
    }

    public Task<OrderDocument> GetByIdAsync(object id, Action<AsyncOptions> setup = null)
    {
        _documents.TryGetValue(id?.ToString() ?? string.Empty, out var document);
        return Task.FromResult(document);
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="58acbcedb9329596820eedc9"><a href="~/run-actions/58acbcedb9329596820eedc9/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/58acbcedb9329596820eedc9/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
