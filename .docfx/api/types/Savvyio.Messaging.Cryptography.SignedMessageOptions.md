---
uid: Savvyio.Messaging.Cryptography.SignedMessageOptions
example:
- *content
---
`SignedMessageOptions` configures the HMAC algorithm and secret used for message signing and verification. The example sets both values, validates the options, and prints the configured algorithm and secret length.

```csharp
// Program.cs
using System;
using Cuemon.Security.Cryptography;
using Savvyio.Messaging.Cryptography;

var options = new SignedMessageOptions
{
    SignatureAlgorithm = KeyedCryptoAlgorithm.HmacSha256,
    SignatureSecret = new byte[] { 1, 2, 3 }
};
options.ValidateOptions();

Console.WriteLine($"Algorithm={options.SignatureAlgorithm}");
Console.WriteLine($"SecretLength={options.SignatureSecret.Length}");
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="ad94870a78a1fe706a8fbc27"><a href="~/run-actions/ad94870a78a1fe706a8fbc27/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/ad94870a78a1fe706a8fbc27/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
