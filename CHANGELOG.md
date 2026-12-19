# Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

For more details, please refer to `PackageReleaseNotes.txt` on a per assembly basis in the `.nuget` folder.

## [6.0.1] - 2026-12-19

This is a patch release that updates package dependencies, removes the central `System.Security.Cryptography.Pkcs` version pins and the `SQLitePCLRaw.bundle_e_sqlite3` test dependency, splits the CI and release workflows, and moves the documentation image to the shared `codebeltnet/docfx` builder. It does not change the public API.

### Added

- Added GitHub Actions workflows `verify.yml`, `pr.yml`, `prerelease.yml`, `release.yml`, `deploy.yml` and `assurance.yml` for shared verification, pull requests, prereleases, releases, deployment and release assurance, with NuGet publication from `vX.Y.Z` tags through Trusted Publishing in the protected `nuget-org` environment,
- Added `.github/scripts/resolve-docfx-completion.sh` and `.github/scripts/test-docfx-completion.sh` for resolving and testing DocFX completion,
- Added DocFX image checks in `.docfx/TestDocfxImage.ps1`, including a responsive layout check at 390, 768 and 1280 pixels,
- Added Native and Docker run actions to the API examples, with script generation in `.docfx/BuildRunActions.ps1` and validation of the manifest, Markdown references and generated scripts in `.docfx/TestRunActions.ps1`,
- Added a NuGet package overview to the documentation site in `.docfx/packages/index.md`, kept tracked through a `.gitignore` exception.

### Changed

- Changed `.docfx/BuildDocfxImage.ps1` to build the documentation image with the shared `codebeltnet/docfx:2` builder instead of the local Dockerfile and NGINX configuration,
- Changed `.docfx/docfx.json` to drop the hard-coded `TargetFramework` property from the API metadata builds, to include the package overview pages in the site content, to combine the namespace and type overwrite globs into one entry, and to load the Context7 widget from the site footer, which previously came from the removed layout template,
- Changed `Directory.Packages.props` to upgrade AWSSDK.SQS and AWSSDK.SimpleNotificationService from 4.1.0 to 4.1.100.1, Azure.Storage.Queues from 12.28.1 to 12.28.2, Dapper.StrongName from 2.1.89 to 2.1.100, the three NATS.Client packages from 3.3.2 to 3.4.1 and RabbitMQ.Client from 7.2.2 to 7.3.1,
- Changed `Directory.Packages.props` to upgrade the seven Cuemon packages, Codebelt.Extensions.Newtonsoft.Json and Codebelt.Extensions.YamlDotNet from 11.0.0 to 11.0.1,
- Changed `Directory.Packages.props` to upgrade Microsoft.Extensions.Logging.Abstractions from 11.0.0 to 11.0.1, Microsoft.Data.Sqlite from 11.0.0 to 11.0.1 for net11.0 and to 10.0.16 for net10.0, and the three Microsoft.EntityFrameworkCore packages from 11.0.0 to 11.0.1 for net11.0 and from 10.0.15 to 10.0.16 for net10.0,
- Changed `Directory.Packages.props` to upgrade Codebelt.Coverlet.MTP from 11.0.0 to 11.1.0, Codebelt.Extensions.Xunit.App from 13.0.0 to 13.0.1, Microsoft.NET.Test.Sdk from 18.12.0 to 18.13.0, SonarAnalyzer.CSharp from 10.36.0.15337 to 10.38.0.16364, xunit.runner.visualstudio from 4.0.1 to 4.0.2, and xunit.v3 and xunit.v3.runner.console from 4.0.3 to 4.0.4,
- Changed the `service-update.yml` workflow to use kebab-case inputs `source-repo`, `source-version` and `dry-run`, to run only on `main`, and to reject conflicting legacy payload keys,
- Changed the `trigger-downstream.yml` workflow to send the legacy `source_repo` and `source_version` keys beside `source-repo` and `source-version` during migration, to validate `dispatch-targets.json`, and to dispatch only after the assurance workflow succeeds,
- Changed `.github/scripts/bump-nuget.py` to reject service updates that do not name a stable MAJOR.MINOR.PATCH version, and to read and write `Directory.Packages.props` as UTF-8,
- Changed the `scorecard.yml` workflow to pin the scorecard action to v2.6.0, run on `ubuntu-26.04` with least-privilege permissions, and run on `main` and its weekly schedule only,
- Changed the README to replace the CI badge with the Savvy I/O PR Flow badge and to add a Greptile badge,
- Changed `.github/CONTRIBUTING.md` and `AGENTS.md` to describe the split workflows and the release flow, and `AGENTS.md` to record naming conventions for workflow identifiers and the rule for confining legacy dispatch keys to the dispatch boundary.

### Removed

- Removed `.github/workflows/ci-pipeline.yml`, which the split verification and release workflows replace,
- Removed `.docfx/Dockerfile.docfx`, `.docfx/nginx.conf` and `.docfx/.dockerignore`, which the shared DocFX builder image replaces,
- Removed `.docfx/templates/savvyio/layout/_master.tmpl`, whose layout loaded the Context7 widget,
- Removed the central `System.Security.Cryptography.Pkcs` version pins for net11.0 and net10.0 from `Directory.Packages.props`, including the comment that described them as a vulnerability pin,
- Removed the direct `SQLitePCLRaw.bundle_e_sqlite3` test dependency from `test/Savvyio.Assets.Dapper.Tests` and its central version in `Directory.Packages.props`,
- Removed the documentation pages for `Savvyio.Reflection` and `Savvyio.Reflection.AssemblyContext`, which the library source does not declare.

### Fixed

- Fixed the `Savvyio.Extensions.DependencyInjection` documentation that listed `AddConfiguredOptions` among its methods and called it in the `ServiceCollectionExtensions` example, although Savvy I/O does not declare that method.

## [6.0.0] - 2026-11-12

This is a major release that adds .NET 11 support, removes .NET 9 support, and moves configured options to the Microsoft Options pipeline. It also updates dependencies and development infrastructure and fixes NATS cancellation and documentation asset caching.

### Added

- .NET 11 support alongside .NET 10 across packages and tests, with corresponding Entity Framework Core, SQLite, logging, and cryptography package declarations,
- `SonarAnalyzer.CSharp` 10.36.0.15337 for non-test projects.

### Changed

- Configured options use Cuemon's `AddConfiguredOptions`: direct `TOptions` and the default `IOptions<TOptions>.Value` share an instance and the Microsoft configuration, post-configuration, and validation pipeline,
- Options configuration and validation are deferred until materialization; recoverable parameter-object validation failures surface as `OptionsValidationException` instead of `ArgumentException` during registration. The first `AddConfiguredOptions` registration per options type is retained; use `Configure<TOptions>` for additional composition. Injectable `Action<TOptions>` remains the original setup delegate and does not include the Microsoft pipeline,
- CI runs tests on .NET 11, checks tracked line endings, and uses Ubuntu 26.04; local test environments provide separate .NET 10 and .NET 11 containers,
- The scorecard workflow updates its checkout, analysis, artifact upload, and CodeQL upload actions and pins them to commit hashes,
- Contributor guidance, package READMEs, and DocFX availability reflect the supported frameworks; DocFX namespace listings use description lists,
- Service-update automation validates release dates, preserves pending release versions and existing package blocks, and uses the modern framework availability fallback,
- Updated `AWSSDK.SQS` from 4.0.100.18 to 4.1.0 and `AWSSDK.SimpleNotificationService` from 4.0.100.19 to 4.1.0,
- Updated `Codebelt.Extensions.Newtonsoft.Json` and `Codebelt.Extensions.YamlDotNet` from 10.1.9 to 11.0.0, and `Codebelt.Extensions.Xunit.App` from 12.0.2 to 13.0.0,
- Tests use Codebelt’s `PriorityTestMethodOrderer` in place of the local priority orderer,
- Updated `Cuemon.Extensions.Collections.Generic`, `Cuemon.Extensions.Core`, `Cuemon.Extensions.DependencyInjection`, `Cuemon.Extensions.IO`, `Cuemon.Extensions.Reflection`, `Cuemon.Extensions.Text.Json`, and `Cuemon.Security.Cryptography` from 10.8.1 to 11.0.0,
- Updated `DapperExtensions.StrongNameReference` from 1.11.0 to 1.12.0,
- Updated `Codebelt.Coverlet.MTP` from 10.1.0 to 11.0.0, `Microsoft.NET.Test.Sdk` from 18.11.0 to 18.12.0, and `Microsoft.Testing.Extensions.HangDump` from 2.5.1 to 2.5.3,
- Updated `NATS.Client.Core`, `NATS.Client.JetStream`, and `NATS.Client.Simplified` from 3.3.1 to 3.3.2,
- Updated `xunit.v3` and `xunit.v3.runner.console` from 4.0.2 to 4.0.3,
- Updated the .NET 10 declarations for `Microsoft.Data.Sqlite`, `Microsoft.Extensions.Logging.Abstractions`, and `System.Security.Cryptography.Pkcs` from 10.0.13 to 11.0.0, and `Microsoft.EntityFrameworkCore`, `Microsoft.EntityFrameworkCore.InMemory`, and `Microsoft.EntityFrameworkCore.Relational` from 10.0.13 to 10.0.15; the .NET 11 declarations for these packages use 11.0.0.

### Removed

- .NET 9 support; consumers must target .NET 10 or later,
- The .NET 9-only direct `System.Linq.Async` 7.0.1 reference from `Savvyio.Messaging`,
- `Savvyio.Reflection.AssemblyContext`; dispatcher, handler, and message converter discovery now uses `Cuemon.Reflection.AssemblyContext.GetCurrentDomainAssemblies`,
- `Savvyio.Extensions.DependencyInjection.ServiceCollectionExtensions.AddConfiguredOptions`; import `Cuemon.Extensions.DependencyInjection` or update fully qualified calls to use the Cuemon implementation,
- The `Xunit.v3.Priority` direct dependency from test projects and the local `PriorityMethodOrderer` shim,
- The repository's test Dockerfile and benchmark prompt.

### Fixed

- NATS event publishing checks cancellation before serializing or publishing the message,
- Fingerprinted documentation assets use immutable caching for successful and 304 responses, no-store for errors, and full responses instead of ranges.

## [5.0.13] - 2026-10-18

This is a patch release focused on DocFX publishing pipeline hardening, expanded test coverage for configured options, discovery, and JSON converters, shared dependency and Entity Framework Core updates, documentation sitemap correction, and consolidated repository agent guidance.

### Added

- Configured options verification across dependency injection extensions with shared assertions covering direct, Microsoft Options, and callback consumption forms,
- Automatic dispatcher, handler, and assembly context discovery coverage including duplicate-free results, ordinal filtering, transitive traversal, and caching semantics,
- JSON message converter coverage across Newtonsoft.Json and Text.Json including null writer guards and concrete CloudEvent resolution excluding abstract candidates.

### Changed

- DocFX publishing pipeline hardened with reliable restore and error handling, dhi.io nginx serving with dedicated config and lean build context, separate member pages, ms-style template, mobile navigation, corrected GitHub link, and sitemap for docs.savvyio.net,
- Contributor test guidance corrected to dotnet test --project syntax with integration-dependent exclusion wording,
- Updated "AWSSDK.SQS" from 4.0.100.13 to 4.0.100.18,
- Updated "AWSSDK.SimpleNotificationService" from 4.0.100.13 to 4.0.100.19,
- Updated "Azure.Storage.Queues" from 12.27.1 to 12.28.1,
- Updated "Codebelt.Extensions.Newtonsoft.Json" from 10.1.8 to 10.1.9,
- Updated "Codebelt.Extensions.Xunit.App" from 12.0.1 to 12.0.2,
- Updated "Codebelt.Extensions.YamlDotNet" from 10.1.8 to 10.1.9,
- Updated "Cuemon.Extensions.Collections.Generic" from 10.7.1 to 10.8.1,
- Updated "Cuemon.Extensions.Core" from 10.7.1 to 10.8.1,
- Updated "Cuemon.Extensions.DependencyInjection" from 10.7.1 to 10.8.1,
- Updated "Cuemon.Extensions.IO" from 10.7.1 to 10.8.1,
- Updated "Cuemon.Extensions.Reflection" from 10.7.1 to 10.8.1,
- Updated "Cuemon.Extensions.Text.Json" from 10.7.1 to 10.8.1,
- Updated "Cuemon.Security.Cryptography" from 10.7.1 to 10.8.1,
- Updated "Dapper.StrongName" from 2.1.86 to 2.1.89,
- Updated "Microsoft.Data.Sqlite" from 10.0.12 to 10.0.13,
- Updated "Microsoft.Extensions.Logging.Abstractions" from 10.0.12 to 10.0.13,
- Updated "Microsoft.NET.Test.Sdk" from 18.10.0 to 18.11.0,
- Updated "Microsoft.Testing.Extensions.HangDump" from 2.4.1 to 2.5.1,
- Updated "Moq" from 4.20.72 to 4.21.0,
- Updated "NATS.Client.Core" from 3.2.0 to 3.3.1,
- Updated "NATS.Client.JetStream" from 3.2.0 to 3.3.1,
- Updated "NATS.Client.Simplified" from 3.2.0 to 3.3.1,
- Updated "xunit.v3" from 4.0.1 to 4.0.2,
- Updated "xunit.v3.runner.console" from 4.0.1 to 4.0.2,
- Updated "xunit.runner.visualstudio" from 4.0.0 to 4.0.1,
- Updated "Microsoft.EntityFrameworkCore" from 9.0.20 to 9.0.21 under $(TargetFramework.StartsWith('net9')),
- Updated "Microsoft.EntityFrameworkCore.InMemory" from 9.0.20 to 9.0.21 under $(TargetFramework.StartsWith('net9')),
- Updated "Microsoft.EntityFrameworkCore.Relational" from 9.0.20 to 9.0.21 under $(TargetFramework.StartsWith('net9')),
- Updated "Microsoft.EntityFrameworkCore" from 10.0.12 to 10.0.13 under $(TargetFramework.StartsWith('net10')),
- Updated "Microsoft.EntityFrameworkCore.InMemory" from 10.0.12 to 10.0.13 under $(TargetFramework.StartsWith('net10')),
- Updated "Microsoft.EntityFrameworkCore.Relational" from 10.0.12 to 10.0.13 under $(TargetFramework.StartsWith('net10')),
- Consolidated the full test, benchmark, and XML documentation guidance into AGENTS.md with explicit path scopes, and updated guidance references in .bot/README.md.

### Removed

- Removed `.github/copilot-instructions.md` after consolidating its guidance into AGENTS.md.

## [5.0.12] - 2026-09-13

This is a patch release focused on test infrastructure enhancements for NATS and RabbitMQ messaging extensions, dependency updates to latest stable versions, and improved contributor documentation.

### Added

- Test helper utilities for NATS and RabbitMQ functional tests: MessageTestHelper for channel-based message reading with timeout support, NatsTestEnvironment and RabbitMqTestEnvironment for environment detection and port configuration,
- Observable NatsCommandQueue and NatsEventBus implementations for test state capture and verification without coupling to test framework specifics,
- CI pipeline integration test jobs for NATS and RabbitMQ with Docker service startup, health checks, and structured test execution,
- Local NATS and RabbitMQ testing documentation in README.md with Docker Compose service startup, health verification, functional test execution steps, and cleanup procedures for developers.

### Changed

- NATS and RabbitMQ functional test suites updated with new test helper utilities and observable implementations for improved state capture and test verification,
- Package dependencies updated to latest stable versions: AWSSDK.SQS and AWSSDK.SimpleNotificationService (4.0.100.8 → 4.0.100.13), Codebelt.Extensions.Newtonsoft.Json (10.1.7 → 10.1.8), Codebelt.Extensions.Xunit.App (11.2.1 → 12.0.1), Codebelt.Extensions.YamlDotNet (10.1.6 → 10.1.8), Cuemon extension packages (10.7.0 → 10.7.1), Dapper.StrongName (2.1.79 → 2.1.86), Microsoft.Data.Sqlite (10.0.11 → 10.0.12), Microsoft.Extensions.Logging.Abstractions (10.0.11 → 10.0.12), Microsoft.NET.Test.Sdk (18.9.0 → 18.10.0), MinVer (7.0.0 → 8.0.0), NATS.Client packages (3.1.0 → 3.2.0), xunit.v3 and xunit.v3.runner.console (3.2.2 → 4.0.1), xunit.runner.visualstudio (3.1.5 → 4.0.0), EntityFrameworkCore packages (net9: 9.0.19 → 9.0.20, net10: 10.0.11 → 10.0.12),
- Build configuration updated: test projects now use Microsoft.Testing.Extensions.CodeCoverage (18.11.2) instead of coverlet.msbuild and coverlet.collector for code coverage collection,
- CI pipeline enhanced with separate integration_test_rabbitmq and integration_test_nats jobs supporting JetStream (NATS) and management plugins (RabbitMQ),
- CONTRIBUTING.md restructured with Codebelt .NET library integration context, repository shape overview, build and test execution procedures, and supported test environment specifications (WSL-Ubuntu, Docker-Ubuntu),
- xUnit v3 test ordering API updated: TestCaseOrderer replaced with TestMethodOrderer and PriorityOrderer replaced with PriorityMethodOrderer across all test classes.

### Fixed

- NATS subscription readiness improved to properly handle multiple concurrent subscriptions, ensuring WaitUntilSubscribedAsync completes after all subscriptions are ready,
- NATS and RabbitMQ port bindings restricted to loopback address for enhanced security and isolation during local testing,
- RabbitMQ CI startup verification improved with retry loop using rabbitmq-diagnostics health checks instead of unreliable await_startup command.

### Removed

- Removed `coverlet.collector` and `coverlet.msbuild` from test project dependencies.

## [5.0.11] - 2026-08-16

This is a patch release focused on dependency updates to latest stable versions and Docker test environment consolidation.

### Changed

- Dependency versions bumped to latest stable releases: AWSSDK.SQS and AWSSDK.SimpleNotificationService (4.0.100.6 → 4.0.100.8), Codebelt.Extensions.Newtonsoft.Json (10.1.6 → 10.1.7), Codebelt.Extensions.Xunit.App (11.1.2 → 11.2.1), Cuemon extension packages (10.5.5 → 10.7.0), Microsoft.Data.Sqlite (10.0.10 → 10.0.11), SQLitePCLRaw.bundle_e_sqlite3 (3.0.4 → 3.0.5), Microsoft.Extensions.Logging.Abstractions (10.0.10 → 10.0.11), Microsoft.NET.Test.Sdk (18.8.1 → 18.9.0), NATS.Client packages (3.0.1 → 3.1.0), RabbitMQ.Client (7.2.1 → 7.2.2), EntityFrameworkCore packages for net9 (9.0.18 → 9.0.19), EntityFrameworkCore packages for net10 (10.0.10 → 10.0.11),
- Docker test environments consolidated from separate net9 and net10 configurations into a single unified image (codebeltnet/ubuntu-testrunner:8-9-10-11) supporting testing across multiple .NET versions with consistent runtime.

## [5.0.10] - 2026-07-26

This is a patch release focused on dependency updates, code analysis hardening, .NET 9 modernization, code style enforcement, and test coverage expansion.

### Added

- SQLitePCLRaw.bundle_e_sqlite3 package to resolve transitive security warnings in test projects,
- Code analysis enforcement in build pipeline with latest analyzer level and recommended mode,
- `.editorconfig` configuration for consistent code style and formatting rules across the codebase,
- Comprehensive tests for Text.Json converters (MessageConverter, RequestConverter),
- Extended Newtonsoft.Json RequestConverter tests with writable properties coverage.

### Changed

- Dependency versions bumped to latest stable releases: AWSSDK.SQS and AWSSDK.SimpleNotificationService (4.0.100 → 4.0.100.6), NATS.Client packages (2.8.2 → 3.0.1), Microsoft.Data.Sqlite (10.0.9 → 10.0.10), Microsoft.Extensions.Logging.Abstractions (10.0.9 → 10.0.10), Microsoft.NET.Test.Sdk (18.7.0 → 18.8.1), EntityFrameworkCore net9 (9.0.17 → 9.0.18), EntityFrameworkCore net10 (10.0.9 → 10.0.10), Codebelt extensions (10.1.5 → 10.1.6, 11.1.1 → 11.1.2), Cuemon extensions (10.5.4 → 10.5.5),
- NGINX base image for DocFX container (1.31.2-alpine → 1.31-alpine),
- Core platform code modernized for .NET 9: replaced object locks with System.Threading.Lock, added CultureInfo.InvariantCulture to culture-aware StringBuilder and string operations, optimized Enumerable.Any() checks to Count > 0 on known collection types,
- Roslyn analyzer suppressions added for CA1711, CA1725, CA1848, and CA1873 with justifications,
- XML documentation examples corrected in Copilot instructions to use proper see cref and c tag formats,
- HandlerServicesDescriptor and converter helper methods extracted for improved code organization and maintainability.

## [5.0.9] - 2026-07-01

This is a patch release focused on API documentation expansion with comprehensive namespace and type examples, DocFX infrastructure restructuring, clear documentation maintenance standards for agents, and multiple NuGet package updates to latest stable versions.

### Added

- Comprehensive API namespace documentation with usage examples, entry points, and Extension Members tables guiding developers to key factories and DI registration methods,
- Per-type DocFX overwrite pages for all public API types (enums, structs, records, classes, static extensions) with realistic, copy/paste-ready code examples sourced from unit and functional tests,
- Detailed DocFX documentation maintenance standards in AGENTS.md covering namespace/type page structure, example requirements, availability documentation, verification workflows, and quality gates.

### Changed

- DocFX build system restructured to separate namespace overwrite files (`api/namespaces/**/*.md`) and type overwrite files (`api/types/**/*.md`) in distinct build.overwrite sections, preventing Markdown files from being processed as conceptual content,
- NGINX version updated to 1.31.2 for docs publishing container,
- AWSSDK.SQS and AWSSDK.SimpleNotificationService upgraded from 4.0.3.1 to 4.0.100,
- Azure.Storage.Queues upgraded from 12.27.0 to 12.27.1,
- Microsoft.Data.Sqlite upgraded from 10.0.8 to 10.0.9,
- Microsoft.Extensions.Logging.Abstractions upgraded from 10.0.8 to 10.0.9,
- Microsoft.NET.Test.Sdk upgraded from 18.6.0 to 18.7.0,
- NATS.Client packages (Core, JetStream, Simplified) upgraded from 2.8.1 to 2.8.2,
- EntityFrameworkCore packages for net9 upgraded from 9.0.16 to 9.0.17,
- EntityFrameworkCore packages for net10 upgraded from 10.0.8 to 10.0.9.

### Fixed

- CI deploy job condition now properly handles skipped optional jobs (such as disabled macOS matrix runs) by using `always()` guard and explicitly checking success status of all upstream jobs to ensure deployment only runs when all required jobs succeed.

## [5.0.8] - 2026-06-06

This is a service update that focuses on package dependencies.

## [5.0.7] - 2026-05-26

This is a patch release focused on Azure.Identity compatibility across target frameworks, RabbitMQ queue durability correction, comprehensive test coverage expansion across multiple extensions, testability improvements with protected virtual methods and constructors for extensibility, dependency updates including LocalStack, NATS.Client, and Microsoft utility packages, and test reliability hardening for distributed mediator scenarios.

### Added

- Comprehensive test coverage across EventDriven, Extensions.Dapper, Extensions.DependencyInjection, Extensions.Dispatchers, Extensions.Newtonsoft.Json, Extensions.QueueStorage, Extensions.RabbitMQ, Extensions.Text.Json, and Domain.EventSourcing modules,
- RabbitMqCommandQueue and RabbitMqEventBus integration tests with detailed command and event messaging scenarios,
- NATS extension tests including NatsCommandQueue and NatsEventBus coverage,
- Amazon SQS/SNS extension tests with AmazonMessage and related queue/bus scenarios,
- EFCore DomainEventDispatcher extension tests and related data store/repository coverage,
- DateTime and DateTimeOffset converter tests for Text.Json serialization,
- Converter tests for Newtonsoft.Json including ValueObjectConverter and AggregateRootConverter,
- AssemblyContext unit tests covering current domain assembly filtering and custom filter callbacks.

### Changed

- Azure.Identity consolidated to 1.21.0 for all target frameworks (previously split as 1.17.2 for net9, 1.21.0 for net10) to resolve transitive dependency conflicts introduced in v5.0.4,
- RabbitMqCommandQueueOptions now defaults Durable to true (was false) to comply with RabbitMQ 4.x deprecation of transient_nonexcl_queues,
- LocalStack Docker image upgraded from 4.13.1 to 4.14.0 for integration testing,
- NATS.Client versions bumped to latest,
- Microsoft testing and logging packages updated to latest minor versions,
- DocFX build environment nginx updated from 1.30.0 to 1.31.0,
- Codebelt and Cuemon utility libraries updated to latest compatible versions,
- AWS CLI Docker image updated to version 2.34.53,
- NatsCommandQueue and NatsEventBus now expose protected virtual methods (PublishMessageAsync, CreateConsumerAsync, CreateJetStreamContext, FetchMessagesAsync, SubscribeMessagesAsync) and ReceivedNatsMessage inner classes for improved testability and extensibility,
- AzureQueue<TRequest> and AzureEventBus now expose protected constructors accepting injected Azure SDK clients for testability without hitting real endpoints,
- AmazonMessage<TRequest>, AmazonCommandQueue, and AmazonEventBus now expose protected virtual factory methods (CreateSimpleQueueServiceClient, CreateSimpleNotificationServiceClient) for improved testability and reduced credential/endpoint branching duplication.

### Fixed

- RabbitMQ command queue configuration no longer produces deprecated transient_nonexcl_queues when using default options,
- GetByIdAsync method now correctly uses object array for id parameter to match API contract,
- DistributedMediatorTest now uses unique email addresses and enhanced retry logic with configurable visibility timeouts to improve test reliability in parallel and cross-platform environments.

### Removed

- NuGet prompt file (`.github/prompts/nuget.prompt.md`) used for package release notes generation.

## [5.0.6] - 2026-04-18

This is a service update that focuses on package dependencies.

## [5.0.5] - 2026-03-25

This is a patch release focused on dependency upgrades across all target frameworks, a build tooling improvement for NuGet package release notes, and test environment refinements.

### Changed

- Package dependencies bumped across all target frameworks: AWSSDK.SQS and AWSSDK.SimpleNotificationService, NATS.Client.* to 2.7.3, Microsoft.EntityFrameworkCore to 9.0.14 / 10.0.5, Microsoft.Extensions.Logging.Abstractions to 9.0.14 / 10.0.5, Azure.Identity to 1.19.0, Dapper.StrongName to 2.1.72, Microsoft.Data.Sqlite to 10.0.5, Microsoft.NET.Test.Sdk to 18.3.0, and coverlet to 8.0.1,
- `Directory.Build.targets` now reads `PackageReleaseNotes.txt` using `File.ReadAllText` instead of the MSBuild `ReadLinesFromFile` task, preserving newlines correctly in NuGet package metadata,
- Test environments split into per-TFM Docker configurations (`Docker-Ubuntu (net9)` and `Docker-Ubuntu (net10)`) using dedicated `codebeltnet/ubuntu-testrunner` images,
- DocFX build image updated from 2.78.4 to 2.78.5.

## [5.0.4] - 2026-02-28

This is a service update that focuses on package dependencies.

> [!IMPORTANT]
> `Azure.Identity` now depends on `Microsoft.Extensions.Configuration.Abstractions` and `Microsoft.Extensions.Hosting.Abstractions` **v10.x**. If you use **Central Package Management** (`Directory.Packages.props`) or otherwise pin `Microsoft.Extensions.*` to an older major version, the upgrade may trigger restore/build failures (e.g., package downgrade/version conflict). Ensure your centrally managed `Microsoft.Extensions.*` versions are compatible before updating.

## [5.0.3] - 2026-02-21

This is a service update that focuses on package dependencies.

## [5.0.2] - 2026-02-15

This is a service update that focuses on package dependencies.

## [5.0.1] - 2026-01-23

This is a service update that focuses on package dependencies.

## [5.0.0] - 2025-11-15

This is a major release that focuses on adapting the latest `.NET 10` release (LTS) in exchange for current `.NET 8` (LTS).

> To ensure access to current features, improvements, and security updates, and to keep the codebase clean and easy to maintain, we target only the latest long-term (LTS), short-term (STS) and (where applicable) cross-platform .NET versions.

## [4.4.2] - 2025-10-20

This is a service update that focuses on package dependencies.

## [4.4.1] - 2025-09-16

This is a service update that focuses on package dependencies.

## [4.4.0] - 2025-08-31

This is a feature release that introduces a generic way to complement [health monitoring](https://learn.microsoft.com/en-us/dotnet/architecture/microservices/implement-resilient-applications/monitor-app-health) by implementing either IHealthCheckProvider{T} or IAsyncHealthCheckProvider{T} on components that is suitable for health checks.

### Added

#### Savvyio.Core

- IAsyncHealthCheckProvider interface in the Savvyio.Diagnostics namespace that defines a contract for asynchronously providing an underlying target that can be probed to assess health status
- IHealthCheckProvider interface in the Savvyio.Diagnostics namespace that defines a contract for providing an underlying target that can be probed to assess health status

### Changed

#### Savvyio.Extensions.NATS

- NatsMessage class in the Savvyio.Extensions.NATS namespace now implements the IHealthCheckProvider{INatsConnection} interface

#### Savvyio.Extensions.QueueStorage

- AzureCommandQueue class in the Savvyio.Extensions.QueueStorage.Commands namespace now implements the IHealthCheckProvider{QueueServiceClient} interface
- AzureEventBus class in the Savvyio.Extensions.QueueStorage.EventDriven namespace now implements the IHealthCheckProvider{Uri} interface

#### Savvyio.Extensions.RabbitMQ

- RabbitMqMessage class in the Savvyio.Extensions.RabbitMQ namespace now implements the IAsyncHealthCheckProvider{IConnection} interface

#### Savvyio.Extensions.SimpleQueueService

- AmazonCommandQueue class in the Savvyio.Extensions.SimpleQueueService.Commands namespace now implements the IHealthCheckProvider{IAmazonSQS} interface
- AmazonEventBus class in the Savvyio.Extensions.SimpleQueueService.EventDriven namespace now implements the IHealthCheckProvider{IAmazonSimpleNotificationService} interface

## [4.3.0] - 2025-08-30

This is a feature release that extends the two projects, `Savvyio.Extensions.Newtonsoft.Json` and `Savvyio.Extensions.Text.Json` with support for Microsoft Dependency Injection.

Also includes a service update that focuses on bumping package dependencies.

### Added

#### Savvyio.Extensions.DependencyInjection.Newtonsoft.Json

- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Newtonsoft.Json namespace that consist of extension methods for the IServiceCollection interface: AddNewtonsoftJsonMarshaller

#### Savvyio.Extensions.DependencyInjection.Text.Json

- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Text.Json namespace that consist of extension methods for the IServiceCollection interface: AddJsonMarshaller

## [4.2.0] - 2025-08-26

This is a feature release that offers support for NATS as a message broker in the context of NATS Work-Queue Stream (Command) and NATS Core Publish-Subscribe (Integration Event).

Also includes a service update that focuses on bumping package dependencies.

### Added

#### Savvyio.Extensions.DependencyInjection.NATS

- NatsCommandQueue{TMarker} class in the Savvyio.Extensions.DependencyInjection.NATS.Commands namespace that provides default implementation of the NatsMessage class for messages holding an ICommand implementation
- NatsCommandQueueOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.NATS.Commands namespace that provides configuration options for NatsCommandQueue{TMarker}
- NatsEventBus{TMarker} class in the Savvyio.Extensions.DependencyInjection.NATS.EventDriven namespace that provides a default implementation of the NatsMessage class for messages holding an IIntegrationEvent implementation
- NatsEventBusOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.NATS.EventDriven namespace that provides configuration options for NatsEventBus{TMarker}
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.NATS namespace that consist of extension methods for the IServiceCollection interface: AddNatsCommandQueue, AddNatsEventBus

#### Savvyio.Extensions.NATS

- NatsCommandQueue class in the Savvyio.Extensions.NATS.Commands namespace that provides a default implementation of the NatsMessage class for messages holding an ICommand implementation
- NatsCommandQueueOptions class in the Savvyio.Extensions.NATS.Commands namespace that provides configuration options for NatsCommandQueue
- NatsEventBus class in the Savvyio.Extensions.NATS.EventDriven namespace that provides a default implementation of the NatsMessage class for messages holding an IIntegrationEvent implementation
- NatsEventBusOptions class in the Savvyio.Extensions.NATS.EventDriven namespace that provides configuration options for NatsEventBus
- NatsMessage class in the Savvyio.Extensions.NATS namespace that provides a base class for NATS message operations, supporting asynchronous disposal and message serialization
- NatsMessageOptions class in the Savvyio.Extensions.NATS namespace that provides configuration options related to NATS

## [4.1.1] - 2025-06-16

This is a service update that focuses on package dependencies.

## [4.1.0] - 2025-06-09

This is a feature release that offers support for RabbitMQ as a message broker in the context of RabbitMQ Worker Queue (Command) and RabbitMQ Publish/Subscribe (Integration Event).

Also includes a service update that primarily focuses on bumping package dependencies.

### Added

#### Savvyio.Extensions.DependencyInjection.RabbitMQ

- RabbitMqCommandQueue{TMarker} class in the Savvyio.Extensions.DependencyInjection.RabbitMQ.Commands namespace that provides default implementation of the RabbitMqMessage class for messages holding an ICommand implementation
- RabbitMqCommandQueueOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.RabbitMQ.Commands namespace that provides configuration options for RabbitMqCommandQueue{TMarker}
- RabbitMqEventBus{TMarker} class in the Savvyio.Extensions.DependencyInjection.RabbitMQ.EventDriven namespace that provides a default implementation of the RabbitMqMessage class for messages holding an IIntegrationEvent implementation
- RabbitMqEventBusOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.RabbitMQ.EventDriven namespace that provides configuration options for RabbitMqEventBus{TMarker}
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.RabbitMQ namespace that consist of extension methods for the IServiceCollection interface: AddRabbitMqCommandQueue, AddRabbitMqEventBus

#### Savvyio.Extensions.RabbitMQ

- RabbitMqCommandQueue class in the Savvyio.Extensions.RabbitMQ.Commands namespace that provides a default implementation of the RabbitMqMessage class for messages holding an ICommand implementation
- RabbitMqCommandQueueOptions class in the Savvyio.Extensions.RabbitMQ.Commands namespace that provides configuration options for RabbitMqCommandQueue
- RabbitMqEventBus class in the Savvyio.Extensions.RabbitMQ.EventDriven namespace that provides a default implementation of the RabbitMqMessage class for messages holding an IIntegrationEvent implementation
- RabbitMqEventBusOptions class in the Savvyio.Extensions.RabbitMQ.EventDriven namespace that provides configuration options for RabbitMqEventBus
- RabbitMqMessage class in the Savvyio.Extensions.RabbitMQ namespace that provides a base class for RabbitMQ message operations, including connection and channel management, marshalling, and resource disposal while ensuring thread-safe initialization of RabbitMQ connectivity
- RabbitMqMessageOptions class in the Savvyio.Extensions.RabbitMQ namespace that provides configuration options for RabbitMqMessage

## [4.0.3] - 2025-05-28

This is a service update that primarily focuses on package dependencies and minor improvements.

### Changed

#### Savvyio.Extensions.SimpleQueueService

- AmazonMessageReceiveOptions class in the Savvyio.Extensions.SimpleQueueService namespace now include a new property, VisibilityTimeout, that is used to set the visibility timeout for messages when receiving them from AWS SQS
- AmazonMessageOptions class in the Savvyio.Extensions.SimpleQueueService namespace now include two new properties, MaxVisibilityTimeoutInSeconds and DefaultVisibilityTimeoutInSeconds, that are used to get the maximum and default visibility timeout for messages when receiving them from AWS SQS

### Fixed

#### Savvyio.Extensions.SimpleQueueService

- AmazonMessage{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace was fixed to work with AWS SDK V4 and later, due to collections defaults to null instead of empty collections (https://docs.aws.amazon.com/sdk-for-net/v4/developer-guide/net-dg-v4.html#net-dg-v4-collections)
  - My take on this aired on LinkedIn: https://www.linkedin.com/feed/update/urn:li:activity:7333199302648926209/

## [4.0.2] - 2025-04-18

This is a service update that focuses on package dependencies.

## [4.0.1] - 2025-01-31

This is a service update that primarily focuses on package dependencies and minor improvements.

## [4.0.0] - 2024-11-13

This major release is first and foremost focused on ironing out any wrinkles that have been introduced with .NET 9 preview releases so the final release is production ready together with the official launch from Microsoft.

### Added

#### Savvyio.Core

- HandlerDiscoveryModel record in the Savvyio namespace that represents a model for handler services discovery
- IHandlerServicesDescriptor interface in the Savvyio namespace that defines a contract about implementations of the IHandler{TRequest} interface such as name, declared members and what type of request they handle

#### Savvyio.Extensions.DependencyInjection

- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection namespace was extended with a new extension method for the IServiceCollection interface: AddHandlerServicesDescriptor
- ServiceProviderExtensions class in the Savvyio.Extensions.DependencyInjection namespace that consist of extension methods for the IServiceCollection interface: WriteHandlerDiscoveriesToLog{TCategoryName}

### Changed

#### Savvyio.Extensions.DependencyInjection

- AddDataStore{TService, T, TOptions} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Data namespace to use a default lifetime of Singleton
- AddDataSource{TService} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection namespace to use a default lifetime of Singleton

#### Savvyio.Extensions.Newtonsoft.Json

- External dependency on `Cuemon.Extensions.Newtonsoft.Json` was changed to `Codebelt.Extensions.Newtonsoft.Json`

## [3.0.0] - 2024-09-01

Noticeable highlights:

- Support for Azure Storage Queue
- Support for Azure Event Grid
- CloudEvent now supports attribute extensions
- Both Newtonsoft and System.Text.Json marshallers now supports naming conventions other than camelCase

### Added

#### Savvyio.Commands.Messaging

- CommandExtensions class in the Savvyio.Commands.Messaging namespace that consist of extension methods for the ICommand interface: ToMessage{T}
- InMemoryCommandQueue class in the Savvyio.Commands.Messaging namespace that provides an in-memory implementation of the IPointToPointChannel{TRequest} interface useful for unit testing and the likes thereof

#### Savvyio.Core

- AcknowledgedEventArgs class in the Savvyio.Messaging namespace that provides data for message related operations
- IAcknowledgeable interface in the Savvyio.Messaging namespace that defines a generic way to make a message acknowledgeable
- AsyncEventHandler{TEventArgs} delegate in the Savvyio namespace that represents the method that will handle an event when the event provides data asynchronously

#### Savvyio.EventDriven.Messaging

- CloudEventExtensions class in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace that consist of extension methods for the ICloudEvent{T} interface: SignCloudEvent{T}
- SignedCloudEventExtensions class in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace that consist of extension methods for the ISignedCloudEvent{T} interface: CheckCloudEventSignature{T}
- SignedCloudEvent{T} class in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace that provides a default implementation of the ISignedCloudEvent{T} interface
- CloudEvent{T} class in the Savvyio.EventDriven.Messaging.CloudEvents namespace that provides a default implementation of the ICloudEvent{T} interface
- MessageExtensions class in the Savvyio.EventDriven.Messaging.CloudEvents namespace that consist of extension methods for the IMessage{T} interface: ToCloudEvent{T}
- IntegrationEventExtensions class in the Savvyio.EventDriven.Messaging namespace that consist of extension methods for the IIntegrationEvent interface: ToMessage{T}
- InMemoryEventBus class in the Savvyio.EventDriven.Messaging namespace that provides an in-memory implementation of the IPublishSubscribeChannel{TRequest} interface useful for unit testing and the likes thereof

#### Savvyio.Extensions.DependencyInjection

- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Domain namespace was extended with a new extension method for the IServiceCollection interface: AddUnitOfWork{TService}

#### Savvyio.Extensions.DependencyInjection.QueueStorage

- AzureCommandQueue{TMarker} class in the Savvyio.Extensions.DependencyInjection.QueueStorage.Commands namespace that provides a default implementation of the AzureCommandQueue class that is optimized for Dependency Injection
- AzureEventBus{TMarker} class in the Savvyio.Extensions.DependencyInjection.QueueStorage.EventDriven namespace that provides a default implementation of the AzureEventBus class that is optimized for Dependency Injection
- AzureEventBusOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.QueueStorage.EventDriven namespace that provides configuration options for AzureEventBus{TMarker}
- AzureQueueOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.QueueStorage namespace that provides configuration options for AzureQueueOptions{TMarker}
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.QueueStorage namespace that consist of extension methods for the IServiceCollection interface: AddAzureCommandQueue, AddAzureEventBus

#### Savvyio.Extensions.Newtonsoft.Json

- JsonSerializerExtensions class in the Savvyio.Extensions.Newtonsoft.Json namespace that consist of extension methods for the JsonSerializer class: ResolvePropertyKeyByConvention, ResolveDictionaryKeyByConvention

#### Savvyio.Extensions.QueueStorage

- AzureCommandQueue class in the Savvyio.Extensions.QueueStorage.Commands namespace provides an Azure Storage Queue implementation of the IPointToPointChannel{TRequest}
- AzureEventBus class in the Savvyio.Extensions.QueueStorage.EventDriven namespace provides a combined Azure Event Grid/Azure Storage Queue implementation of the IPublishSubscribeChannel{TRequest}
- AzureEventBusOptions class in the Savvyio.Extensions.QueueStorage.EventDriven namespace that provides configuration options for AzureEventBus
- AzureQueue{TRequest} class in the Savvyio.Extensions.QueueStorage namespace that represents the base class from which all implementations of Azure Storage Queue should derive
- AzureQueueOptions class in the Savvyio.Extensions.QueueStorage namespace that provides configuration options for AzureQueue{TRequest}
- AzureQueueReceiveOptions class in the Savvyio.Extensions.QueueStorage namespace that provides options that is related to receiving messages from an Azure Storage Queue
- AzureQueueSendOptions class in the Savvyio.Extensions.QueueStorage namespace that provides options that is related to sending messages from an Azure Storage Queue

### Changed

#### Savvyio.Commands

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Core

- Dependencies to latest and greatest with respect to TFMs
- IMessage interface to inherit from IAcknowledgeable

#### Savvyio.Domain

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Domain.EventSourcing

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.EventDriven

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.Dapper

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.DapperExtensions

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.DependencyInjection

- Dependencies to latest and greatest with respect to TFMs
- AddDataStore{TService, T} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Data namespace to use a default lifetime of Scoped
- AddDataStore{TService, T, TOptions} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Data namespace to use a default lifetime of Scoped
- AddRepository{TService, TEntity, TKey} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Domain namespace to use a default lifetime of Scoped
- AddMarshaller{TService} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection namespace to use a default lifetime of Singleton
- AddDataSource{TService} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection namespace to use a default lifetime of Scoped
- ConfigureTriple{TOptions} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection namespace was renamed to: AddConfiguredOptions{TOptions}

#### Savvyio.Extensions.DependencyInjection.Dapper

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.DependencyInjection.DapperExtensions

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.DependencyInjection.Domain

- Dependencies to latest and greatest with respect to TFMs
- AddAggregateRepository{TService, TEntity, TKey} extension method on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Domain namespace to use a default lifetime of Scoped

#### Savvyio.Extensions.DependencyInjection.EFCore

- Dependencies to latest and greatest with respect to TFMs
- DefaultEfCoreDataStore{T, TMarker} class in the Savvyio.Extensions.DependencyInjection.EFCore namespace was renamed to EfCoreDataStore{T, TMarker}

#### Savvyio.Extensions.DependencyInjection.EFCore.Domain

- Dependencies to latest and greatest with respect to TFMs
- AddEfCoreAggregateDataSource extension methods on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain namespace uses Action{ServiceOptions} instead of Action{EfCoreServiceOptions}
- AddEfCoreAggregateRepository extension methods on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain namespace uses Action{ServiceOptions} instead of Action{EfCoreServiceOptions}

#### Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing

- Dependencies to latest and greatest with respect to TFMs
- AddEfCoreTracedAggregateRepository extension methods on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing namespace uses Action{ServiceOptions} instead of Action{EfCoreServiceOptions}

#### Savvyio.Extensions.DependencyInjection.SimpleQueueService

- Dependencies to latest and greatest with respect to TFMs
- AddAmazonCommandQueue extension methods on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService namespace to use a default lifetime of Singleton
- AddAmazonEventBus extension methods on the ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService namespace to use a default lifetime of Singleton

#### Savvyio.Extensions.Dispatchers

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.EFCore

- Dependencies to latest and greatest with respect to TFMs
- EfCoreDataStore{T, TOptions} abstract class in the Savvyio.Extensions.EFCore namespace was refactored to EfCoreDataStore{T} class using fixed EfCoreQueryOptions{T} while making it consistent with other default implementations

#### Savvyio.Extensions.EFCore.Domain

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.EFCore.Domain.EventSourcing

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.Newtonsoft.Json

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.SimpleQueueService

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.Text.Json

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Messaging

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Queries

- Dependencies to latest and greatest with respect to TFMs

### Fixed

#### Savvyio.Extensions.Newtonsoft.Json

- MessageConverter class in the Savvyio.Extensions.Newtonsoft.Json.Converters namespace so that it supports other naming conventions than the default (camelCase)
- RequestConverter class in the Savvyio.Extensions.Newtonsoft.Json.Converters namespace so that it supports other naming conventions than the default (camelCase)

#### Savvyio.Extensions.Text.Json

- MessageConverter class in the Savvyio.Extensions.Text.Json.Converters namespace so that it supports other naming conventions than the default (camelCase)
- RequestConverter class in the Savvyio.Extensions.Text.Json.Converters namespace so that it supports other naming conventions than the default (camelCase)

### Removed

#### Savvyio.Commands

- CommandExtensions class from the Savvyio.Commands.Messaging namespace and moved it to its own assembly (Savvyio.Commands.Messaging)
- InMemoryCommandQueue record from the Savvyio.Commands.Messaging namespace and moved it to its own assembly (Savvyio.Commands.Messaging)

#### Savvyio.Core

- MessageExtensions class from the Savvyio.Messaging.Cryptography namespace and moved it to its own assembly (Savvyio.Messaging)
- SignedMessage record from the Savvyio.Messaging.Cryptography namespace and moved it to its own assembly (Savvyio.Messaging)
- SignedMessageOptions class from the Savvyio.Messaging.Cryptography namespace and moved it to its own assembly (Savvyio.Messaging)
- Message record from the Savvyio.Messaging namespace and moved it to its own assembly (Savvyio.Messaging)
- MessageExtensions class from the Savvyio.Messaging namespace and moved it to its own assembly (Savvyio.Messaging)
- MessageOptions class from the Savvyio.Messaging namespace and moved it to its own assembly (Savvyio.Messaging)

#### Savvyio.EventDriven

- CloudEvent record from the Savvyio.EventDriven.Messaging.CloudEvents namespace and moved it to its own assembly (Savvyio.EventDriven.Messaging)
- CloudEventExtensions class from the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace and moved it to its own assembly (Savvyio.EventDriven.Messaging)
- SignedCloudEvent class from the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace and moved it to its own assembly (Savvyio.EventDriven.Messaging)
- MessageExtensions class from the Savvyio.EventDriven.Messaging.CloudEvents namespace and moved it to its own assembly (Savvyio.EventDriven.Messaging)
- InMemoryEventBus class from the Savvyio.EventDriven.Messaging namespace and moved it to its own assembly (Savvyio.EventDriven.Messaging)
- IntegrationEventExtensions class from the Savvyio.EventDriven.Messaging namespace and moved it to its own assembly (Savvyio.EventDriven.Messaging)

#### Savvyio.Extensions.DependencyInjection.EFCore

- EfCoreServiceOptions class from the Savvyio.Extensions.DependencyInjection.EFCore namespace

#### Savvyio.Extensions.EFCore

- DefaultEfCoreDataStore{T} class in the Savvyio.Extensions.EFCore namespace

## [2.2.0] - 2024-04-10

### Changed

#### Savvyio.Core

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.Dapper

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.DapperExtensions

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.DependencyInjection

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.EFCore

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.EFCore.Domain

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.EFCore.Domain.EventSourcing

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.Newtonsoft.Json

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.SimpleQueueService

- Dependencies to latest and greatest with respect to TFMs

#### Savvyio.Extensions.Text.Json

- Dependencies to latest and greatest with respect to TFMs

## [2.1.0] - 2024-03-05

### Added

#### Savvyio.Core

- MessageExtensions class in the Savvyio.Messaging.Cryptography namespace that consist of extension methods for the IMessage{T} interface: Sign{T} and CheckSignature{T}
- MessageExtensions class in the Savvyio.Messaging namespace that consist of extension methods for the IMessage{T} interface: Clone{T}

#### Savvyio.Extensions.Newtonsoft.Json

- NewtonsoftJsonMarshaller class in the Savvyio.Extensions.Newtonsoft.Json namespace was extended to include a new static method: Default (that provides a default instance of the NewtonsoftJsonMarshaller class optimized for messaging)

#### Savvyio.Extensions.SimpleQueueService

- AmazonMessageOptions class in the Savvyio.Extensions.SimpleQueueService namespace was extended with a new read-only property, ClientConfigurations, that can be set using the ConfigureClient method
- ClientConfigExtensions class in the Savvyio.Extensions.SimpleQueueService namespace that consist of extension methods for the ClientConfig class: IsValid, SimpleQueueService and SimpleNotificationService

#### Savvyio.Extensions.Text.Json

- JsonMarshaller class in the Savvyio.Extensions.Text.Json namespace was extended to include a new static method: Default (that provides a default instance of the JsonMarshaller class optimized for messaging)

### Changed

#### Savvyio.Commands

- MessageExtensions class in the Savvyio.Commands.Messaging.Cryptography namespace was removed to favor the new generic equivalent in the Savvyio.Messaging.Cryptography namespace

#### Savvyio.EventDriven

- MessageExtensions class in the Savvyio.EventDriven.Messaging.Cryptography namespace was removed to favor the new generic equivalent in the Savvyio.Messaging.Cryptography namespace
- CloudEventExtensions class in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace was extended with new extension methods for the ICloudEvent{T} interface: CheckSignature{T}
- Sign{T} extension method on the CloudEventExtensions class in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace was renamed to SignCloudEvent{T}

#### Savvyio.Extensions.SimpleQueueService

- AmazonCommandQueue class in the Savvyio.Extensions.SimpleQueueService.Commands namespace to use the ClientConfigurations property when configured; otherwise the Endpoint property is used as it has previously (both properties are part of AmazonMessageOptions)
- AmazonEventBus class in the Savvyio.Extensions.SimpleQueueService.EventDriven namespace to use the ClientConfigurations property when configured; otherwise the Endpoint property is used as it has previously (both properties are part of AmazonMessageOptions)
- AmazonMessage{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace to use the ClientConfigurations property when configured; otherwise the Endpoint property is used as it has previously (both properties are part of AmazonMessageOptions)
- AmazonCommandQueue class in the Savvyio.Extensions.SimpleQueueService.Commands namespace to store the full type name of the actual IMessage{T} implementation instead of the enclosing type of the payload data
- AmazonEventBus class in the Savvyio.Extensions.SimpleQueueService.EventDriven namespace to store the full type name of the actual IMessage{T} implementation instead of the enclosing type of the payload data
- AmazonMessage{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace to use the full type name of the actual IMessage{T} implementation instead of the enclosing type of the payload data glued together with MakeGenericType on IMessage{T}

## [2.0.0] - 2024-02-11

### Added

#### Savvyio.Commands

- MessageExtensions class in the Savvyio.Commands.Messaging.Cryptography namespace that consist of extension methods for the IMessage{T} interface: Sign{T}

#### Savvyio.Core

- ISignedMessage{T} interface in the Savvyio.Messaging.Cryptography namespace that defines a generic way to wrap an IRequest inside a cryptographically signed message
- SignedMessage{T} record in the Savvyio.Messaging.Cryptography namespace that provides a default implementation of the ISignedMessage{T} interface
- SignedMessageOptions class in the Savvyio.Messaging.Cryptography namespace that specifies options that is related to wrapping an IRequest implementation inside a cryptographically signed message
- IMarshaller interface in the Savvyio namespace that defines methods for serializing and deserializing objects to and from a Stream
- MetadataExtensions class in the Savvyio namespace was extended with new extension methods for the IMetadata interface: GetMemberType{T}
- ICommand interface in the Savvyio.Commands namespace that defines a marker interface that specifies an intention to do something (e.g. change the state)
- ICommandDispatcher interface in the Savvyio.Commands namespace that defines a Command dispatcher that uses Fire-and-Forget/In-Only MEP
- ICommandHandler interface in the Savvyio.Commands namespace that defines a handler responsible for objects that implements the ICommand interface
- ITracedAggregateRepository interface in the Savvyio.Domain.EventSourcing namespace that defines a generic way of abstracting traced read- and writable repositories (CRud) that is optimized for Domain Driven Design
- ITracedAggregateRoot interface in the Savvyio.Domain.EventSourcing namespace that defines an Event Sourcing capable contract of an Aggregate as specified in Domain Driven Design
- ITracedDomainEvent interface in the Savvyio.Domain.EventSourcing namespace that specifies something that happened in the domain that you want other parts of the same domain (in-process/inner-application) to be aware of
- IAggregateRepository interface in the Savvyio.Domain namespace that defines a generic way of abstracting persistent repositories (CRUD) that is optimized for Domain Driven Design
- IAggregateRoot interface in the Savvyio.Domain namespace that defines a marker interface of an Aggregate as specified in Domain Driven Design
- IDomainEvent interface in the Savvyio.Domain namespace that defines a marker interface that specifies something that happened in the domain that you want other parts of the same domain (in-process/inner-application) to be made aware of
- IDomainEventDispatcher interface in the Savvyio.Domain namespace that defines a Domain Event dispatcher that uses Fire-and-Forget/In-Only MEP
- IDomainEventHandler interface in the Savvyio.Domain namespace that specifies a handler responsible for objects that implements the IDomainEvent interface
- IEntity interface in the Savvyio.Domain namespace that defines an Entity as specified in Domain Driven Design
- IIntegrationEvent interface in the Savvyio.EventDriven namespace that defines a marker interface that specifies something that happened when an Aggregate was successfully persisted and you want other subsystems (out-process/inter-application) to be made aware of
- IIntegrationEventDispatcher interface in the Savvyio.EventDriven namespace that defines an Integration Event dispatcher that uses Fire-and-Forget/In-Only MEP
- IIntegrationEventHandler interface in the Savvyio.EventDriven namespace that specifies a handler responsible for objects that implements the IIntegrationEvent interface
- IQuery interface in the Savvyio.Queries namespace that defines a marker interface that specifies something that returns data
- IQueryDispatcher interface in the Savvyio.Queries namespace that defines a Query dispatcher that uses Request-Reply/In-Out MEP
- IQueryHandler interface in the Savvyio.Queries namespace that defines a handler responsible for objects that implements the IQuery interface
- ISignedCloudEvent{T} interface in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace that defines a generic way to wrap an IRequest inside a CloudEvents compliant message format
- ICloudEvent{T} interface in the Savvyio.EventDriven.Messaging.CloudEvents namespace that defines a generic way to wrap an IRequest inside a CloudEvents compliant message format
- AssemblyContext class in the Savvyio.Reflection namespace that provides a set of static methods and properties to manage and filter assemblies in the current application domain

#### Savvio.EventDriven

- MessageExtensions class in the Savvyio.EventDriven.Messaging.Cryptography namespace that consist of extension methods for the IMessage{T} interface: Sign{T}
- CloudEventExtensions class in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace that consist of extension methods for the ICloudEvent{T} interface: Sign{T}
- SignedCloudEvent{T} class in the Savvyio.EventDriven.Messaging.CloudEvents.Cryptography namespace that provides a default implementation of the ISignedCloudEvent{T} interface
- CloudEvent{T} class in the Savvyio.EventDriven.Messaging.CloudEvents namespace that provides a default implementation of the ICloudEvent{T} interface
- MessageExtensions class in the Savvyio.EventDriven.Messaging.CloudEvents namespace that consist of extension methods for the IMessage{T} interface: ToCloudEvent{T}

#### Savvyio.Extensions.DependencyInjection

- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection namespace was extended with new extension methods for the IServiceCollection interface: AddMarshaller{TService}

#### Savvyio.Extensions.Newtonsoft.Json

- MessageConverter class in the Savvyio.Extensions.Newtonsoft.Json.Converters namespace that converts an IMessage{T} (or derived) to or from JSON
- RequestConverter class in the Savvyio.Extensions.Newtonsoft.Json.Converters namespace that converts an IRequest to or from JSON
- JsonConverterExtensions class in the Savvyio.Extensions.Newtonsoft.Json namespace was extended with new extension methods for the JsonConverter class: AddMessageConverter, AddRequestConverter
- NewtonsoftJsonMarshaller class in the Savvyio.Extensions.Newtonsoft.Json namespace that provides a class for marshalling data using the Newtonsoft JSON library

#### Savvyio.Extensions.SimpleQueueService

- AmazonMessageReceiveOptions class in the Savvyio.Extensions.SimpleQueueService namespace that provides options that is related to receive operations on AWS SQS

#### Savvyio.Extensions.Text.Json

- DateTimeConverter class in the Savvyio.Extensions.Text.Json.Converters namespace that converts a DateTime value to or from JSON using ISO8601
- DateTimeOffsetConverter class in the Savvyio.Extensions.Text.Json.Converters namespace that converts a DateTimeOffset value to or from JSON using ISO8601
- MessageConverter class in the Savvyio.Extensions.Text.Json.Converters namespace that converts IMessage{T} (or derived) implementations to or from JSON
- MetadataDictionaryConverter class in the Savvyio.Extensions.Text.Json.Converters namespace that converts IMetadataDictionary implementations to or from JSON
- RequestConverter class in the Savvyio.Extensions.Text.Json.Converters namespace that converts IRequest implementations to or from JSON
- JsonConverterExtensions class in the Savvyio.Extensions.Text.Json namespace that consist of extension methods for the JsonConverter class: RemoveAllOf, RemoveAllOf{T}, AddMetadataDictionaryConverter, AddMessageConverter, AddRequestConverter, AddDateTimeConverter and AddDateTimeOffsetConverter
- JsonMarshaller class in the Savvyio.Extensions.Text.Json namespace that provides a class for marshalling data using native JSON support in .NET
- JsonSerializerOptionsExtensions class in the Savvyio.Extensions.Text.Json namespace that consist of extension methods for the JsonSerializerOptions class: Clone

### Changed

#### Savvyio.Commands

- EncloseToMessage{T} extension method on the CommandExtensions class in the Savvyio.Commands.Messaging namespace to ToMessage{T}
- ToMessage{T} extension method on the CommandExtensions class in the Savvyio.Commands.Messaging namespace to include a string that describes the type of command
- MemoryCommandQueue class in the Savvyio.Commands.Messaging namespace to InMemoryCommandQueue (consistency with Microsoft naming convention)

#### Savvyio.Core

- Time property on the IMessage{T} interface in the Savvyio.Messaging namespace from a string signature to a nullable DateTime signature
- Time property on the Message{T} class in the Savvyio.Messaging namespace from a string signature to a nullable DateTime signature
- SetTimestamp{T} extension method on the MetadataExtensions class in the Savvyio namespace to include an optional nullable DateTime parameter
- Request record in the Savvyio namespace to automatically set the member type of the current implementation in the default constructor
- ReceiveAsync method on the IReceiver{TRequest} interface in the Savvyio.Messaging namespace from Task{IEnumerable{IMessage{TRequest}}} to IAsyncEnumerable{IMessage{TRequest}}

#### Savvyio.Domain

- SerializableAttribute and ISerializable implementations was removed from all custom exceptions due to Microsoft decision on deprecating most of the legacy serialization infrastructure https://github.com/dotnet/docs/issues/34893

#### Savvyio.Domain.EventSourcing

- TracedDomainEvent record in the Savvyio.Domain.EventSourcing namespace to exclude optional Type parameter from the constructor

#### Savvyio.EventDriven

- EncloseToMessage{T} extension method on the IntegrationEventExtensions class in the Savvyio.EventDriven.Messaging namespace to ToMessage{T}
- ToMessage{T} extension method on the IntegrationEventExtensions class in the Savvyio.EventDriven.Messaging namespace to include a string that describes the type of event
- MemoryEventBus class in the Savvyio.EventDriven.Messaging namespace to InMemoryEventBus (consistency with Microsoft naming convention)

#### Savvyio.Extensions.EFCore

- EfCoreRepository{TEntity, TKey} class in the Savvyio.Extensions.EFCore namespace to allow access to a new protected property, Set, that returns DbSet{TEntity} and also marked remaining members as virtual
- EfCoreDataSource class in the Savvyio.Extensions.EFCore namespace to use EfCoreDataSourceOptions instead of IOptions{EfCoreDataSourceOptions} on the constructor
- EfCoreDbContext class in the Savvyio.Extensions.EFCore namespace to use EfCoreDataSourceOptions instead of IOptions{EfCoreDataSourceOptions} on the constructor

#### Savvyio.Extensions.EFCore.Domain

- EfCoreAggregateDataSource class in the Savvyio.Extensions.EFCore.Domain namespace to use EfCoreDataSourceOptions instead of IOptions{EfCoreDataSourceOptions} on the constructor

#### Savvyio.Extensions.DependencyInjection.EFCore

- EfCoreDataSource class in the Savvyio.Extensions.EFCore namespace to use EfCoreDataSourceOptions instead of IOptions{EfCoreDataSourceOptions} on the constructor
- EfCoreDbContext class in the Savvyio.Extensions.EFCore namespace to use EfCoreDataSourceOptions instead of IOptions{EfCoreDataSourceOptions} on the constructor

#### Savvyio.Extensions.DependencyInjection.EFCore.Domain

- EfCoreAggregateDataSource{TMarker} class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain namespace to use EfCoreDataSourceOptions instead of IOptions{EfCoreDataSourceOptions} on the constructor

#### Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing

- EfCoreTracedAggregateRepository{TEntity, TKey, TMarker} class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing namespace to include an IMarshaller interface in the constructor that is used when converting between ITracedDomainEvent and arbitrary data
- ToTracedDomainEvent{TEntity, TKey} extension method on the EfCoreTracedAggregateEntityExtensions class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace to include an IMarshaller interface that is used when converting a traced domain event type into a deserialized version of ITracedDomainEvent
- EfCoreTracedAggregateRepository{TEntity, TKey} class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace to include an IMarshaller interface in the constructor that is used when converting between ITracedDomainEvent and arbitrary data
- ToByteArray extension method on the TracedDomainEventExtensions class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace to include an IMarshaller interface that is used when converting an ITracedDomainEvent into an array of bytes

#### Savvyio.Extensions.DependencyInjection.SimpleQueueService

- AmazonCommandQueue{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands namespace was extended to include an IMarshaller interface in the constructor that is used when converting ICommand implementations to messages
- AmazonEventBus{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.EventDriven namespace was extended to include an IMarshaller interface in the constructor that is used when converting IIntegrationEvent implementations to messages
- AmazonCommandQueue{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands namespace to use AmazonCommandQueueOptions{TMarker} instead of IOptions{AmazonCommandQueueOptions{TMarker}} on the constructor
- AmazonEventBus{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands namespace to use AmazonEventBusOptions{TMarker} instead of IOptions{AmazonEventBusOptions{TMarker}} on the constructor

#### Savvyio.Extensions.EFCore.Domain.EventSourcing

- EfCoreTracedAggregateEntity{TEntity, TKey} class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace to include an IMarshaller interface in the constructor that is used when converting between ITracedDomainEvent into a serialized format

#### Savvyio.Extensions.SimpleQueueService

- AmazonCommandQueue class in the Savvyio.Extensions.SimpleQueueService.Commands namespace was extended to include an IMarshaller interface in the constructor that is used when converting ICommand implementations to messages
- AmazonEventBus class in the Savvyio.Extensions.SimpleQueueService.EventDriven namespace was extended to include an IMarshaller interface in the constructor that is used when converting IIntegrationEvent implementations to messages
- AmazonBus{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace to include an IMarshaller interface in the constructor that is used when converting models to messages
- AmazonMessage{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace to include an IMarshaller interface in the constructor that is used when converting models to messages
- AmazonQueue{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace to include an IMarshaller interface in the constructor that is used when converting models to messages
- AmazonMessageOptions class in the Savvyio.Extensions.SimpleQueueService namespace to include a ReceiveContext property as well as two constants (both of type Int32); MaxNumberOfMessages and MaxPollingWaitTimeInSeconds
- AmazonCommandQueue class in the Savvyio.Extensions.SimpleQueueService.Commands namespace to use AmazonCommandQueueOptions instead of IOptions{AmazonCommandQueueOptions} on the constructor
- AmazonEventBus class in the Savvyio.Extensions.SimpleQueueService.Commands namespace to use AmazonEventBusOptions instead of IOptions{AmazonEventBusOptions} on the constructor
- AmazonBus{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace to use AmazonMessageOptions instead of Action{AmazonMessageOptions} on the constructor

#### Savvyio.Extensions.Dispatchers

- UseAutomaticDispatcherDiscovery extension method on the SavvyioOptionsExtensions class in the Savvyio.Extensions namespace to include an optional boolean parameter; bruteAssemblyScanning that defaults to false (former implementation would be equivalent to true)
- UseAutomaticHandlerDiscovery extension method on the SavvyioOptionsExtensions class in the Savvyio.Extensions namespace to include an optional boolean parameter; bruteAssemblyScanning that defaults to false (former implementation would be equivalent to true)

### Removed

#### Savvyio.Commands

- ICommand interface in the Savvyio.Commands namespace was moved to the namespace equivalent in the Savvyio.Core assembly
- ICommandDispatcher interface in the Savvyio.Commands namespace was moved to the namespace equivalent in the Savvyio.Core assembly
- ICommandHandler interface in the Savvyio.Commands namespace was moved to the namespace equivalent in the Savvyio.Core assembly

### Savvyio.Core

- ReceiveAsyncOptions class from the Savvyio.Messaging namespace

#### Savvyio.Domain

- SerializableAttribute and ISerializable implementations was removed from all custom exceptions due to Microsoft decision on deprecating most of the legacy serialization infrastructure https://github.com/dotnet/docs/issues/34893
- ITracedAggregateRepository interface in the Savvyio.Domain.EventSourcing was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly
- ITracedAggregateRoot interface in the Savvyio.Domain.EventSourcing was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly
- ITracedDomainEvent interface in the Savvyio.Domain.EventSourcing was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly
- IAggregateRepository interface in the Savvyio.Domain namespace was moved to the to the namespace equivalent in the Savvyio.Core assembly
- IAggregateRoot interface in the Savvyio.Domain namespace was moved to the to the namespace equivalent in the Savvyio.Core assembly
- IDomainEvent interface in the Savvyio.Domain namespace was moved to the to the namespace equivalent in the Savvyio.Core assembly
- IDomainEventDispatcher interface in the Savvyio.Domain namespace was moved to the to the namespace equivalent in the Savvyio.Core assembly
- IDomainEventHandler interface in the Savvyio.Domain namespace was moved to the to the namespace equivalent in the Savvyio.Core assembly
- IEntity interface in the Savvyio.Domain namespace was moved to the to the namespace equivalent in the Savvyio.Core assembly

#### Savvyio.EventDriven

- IIntegrationEvent interface in the Savvyio.EventDriven namespace to the was moved to the namespace equivalent in the Savvyio.Core assembly
- IIntegrationEventDispatcher interface in the Savvyio.EventDriven was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly
- IIntegrationEventHandler interface in the Savvyio.EventDriven was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly

#### Savvyio.Queries

- IQuery interface in the Savvyio.Queries was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly
- IQueryDispatcher interface in the Savvyio.Queries was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly
- IQueryHandler interface in the Savvyio.Queries was moved to the namespace to the namespace equivalent in the Savvyio.Core assembly

## [1.1.0] - 2022-12-06

### Added

#### Savvyio.Core

- IMessage{T} interface in the Savvyio.Messaging namespace that defines a generic way to wrap an IRequest inside a message
- IPointToPointChannel{TRequest} interface in the Savvyio.Messaging namespace that defines an interface for a bus that is used for interacting with other subsystems (out-process/inter-application) to do something (e.g., change the state)
- IPublisher{TRequest} interface in the Savvyio.Messaging namespace that defines a publisher/sender channel for interacting with other subsystems (out-process/inter-application) to be notified (e.g., made aware of something that has happened)
- IPublishSubscribeChannel{TRequest} interface in the Savvyio.Messaging namespace that defines an interface for a bus that is used for interacting with other subsystems (out-process/inter-application) to be notified (e.g., made aware of something that has happened)
- IReceiver{TRequest} interface in the Savvyio.Messaging namespace that defines a consumer/receiver channel used by subsystems to receive a command and perform one or more actions (e.g., change the state)
- ISender{TRequest} interface in the Savvyio.Messaging namespace that defines a producer/sender channel used for interacting with other subsystems (out-process/inter-application) to do something (e.g., change the state)
- ISubscriber{TRequest} interface in the Savvyio.Messaging namespace that defines a subscriber/receiver channel used by subsystems to subscribe to messages (typically events) to be made aware of something that has happened
- Message record in the Savvyio.Messaging namespace that provides a default implementation of the IMessage{T} interface
- MessageOptions class in the Savvyio.Messaging namespace that specifies options that is related to wrapping an IRequest implementation inside a message
- ReceiveAsyncOptions class in the Savvyio.Messaging namespace that specifies options that is related to implementations of the IReceiver{TRequest} interface
- SubscribeAsyncOptions class in the Savvyio.Messaging namespace that specifies options that is related to implementations of the ISubscriber{TRequest} interface

#### Savvyio.Commands

- CommandExtensions class in the Savvyio.Commands.Messaging namespace that consist of extension methods for the ICommand interface: EncloseToMessage{T}
- MemoryCommandQueue class in the Savvyio.Commands.Messaging namespace that provides an in-memory implementation of the IPointToPointChannel{TRequest} interface useful for unit testing and the likes thereof
- Command record in the Savvyio.Commands namespace to include a default/fallback correlation identifier

#### Savvyio.EventDriven

- IntegrationEventExtensions class in the Savvyio.EventDriven.Messaging namespace that consist of extension methods for the IIntegrationEvent interface: EncloseToMessage{T}
- MemoryEventBus class in the Savvyio.EventDriven.Messaging namespace that provides an in-memory implementation of the IPublishSubscribeChannel{TRequest} interface useful for unit testing and the likes thereof
- IntegrationEvent record in the Savvyio.EventDriven namespace to not care for member type (retrospective: this is only relevant for TracedDomainEvents)

#### Savvyio.Extensions.SimpleQueueService

- AmazonCommandQueue class in the Savvyio.Extensions.SimpleQueueService.Commands namespace that specifies options that provides a default implementation of the AmazonQueue{TRequest} class tailored for messages holding an ICommand implementation
- AmazonCommandQueueOptions class in the Savvyio.Extensions.SimpleQueueService.Commands namespace that specifies options that is related to AWS SQS
- AmazonEventBus class in the Savvyio.Extensions.SimpleQueueService.EventDriven namespace that specifies options that provides a default implementation of the AmazonBus{TRequest} class tailored for messages holding an IIntegrationEvent implementation
- StringExtensions class in the Savvyio.Extensions.SimpleQueueService.EventDriven namespace that consist of extension methods for the string class: ToSnsUri
- AmazonBus{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace that represents the base class from which all implementations in need of bus capabilities should derive
- AmazonMessage{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace that represents the base class from which all implementations of AWS SQS should derive
- AmazonMessageOptions class in the Savvyio.Extensions.SimpleQueueService namespace that specifies options that is related to AWS SQS and AWS SNS
- AmazonQueue{TRequest} class in the Savvyio.Extensions.SimpleQueueService namespace that represents the base class from which all implementations in need of queue capabilities should derive
- AmazonResourceNameOptions class in the Savvyio.Extensions.SimpleQueueService namespace that specifies options that is related to Amazon Resource Name (ARN)

#### Savvyio.Extensions.Newtonsoft.Json

- AggregateRootConverter{TKey} class in the Savvyio.Extensions.Newtonsoft.Json.Converters namespace that converts an AggregateRoot{TKey} to or from JSON
- ValueObjectConverter class in the Savvyio.Extensions.Newtonsoft.Json.Converters namespace that converts a ValueObject to or from JSON
- JsonConverterExtensions class in the Savvyio.Extensions.Newtonsoft.Json namespace that consist of extension methods for the JsonConverter class: AddValueObjectConverter, AddAggregateRootConverter{TKey}, AddMetadataDictionaryConverter

#### Savvyio.Extensions.DependencyInjection

- IPointToPointChannel{TRequest, TMarker} interface in the Savvyio.Extensions.DependencyInjection.Messaging namespace that defines a generic way to support multiple implementations of a bus that is used for interacting with other subsystems (out-process/inter-application) to do something (e.g., change the state)
- IPublisher{TRequest, TMarker} interface in the Savvyio.Extensions.DependencyInjection.Messaging namespace that defines a generic way to support multiple implementations of a publisher/sender channel for interacting with other subsystems (out-process/inter-application) to be notified (e.g., made aware of something that has happened)
- IPublishSubscribeChannel{TRequest, TMarker} interface in the Savvyio.Extensions.DependencyInjection.Messaging namespace that defines a generic way to support multiple implementations of a bus that is used for interacting with other subsystems (out-process/inter-application) to be notified (e.g., made aware of something that has happened)
- IReceiver{TRequest, TMarker} interface in the Savvyio.Extensions.DependencyInjection.Messaging namespace that defines a generic way to support multiple implementations of a consumer/receiver channel used by subsystems to receive a command and perform one or more actions (e.g., change the state)
- ISender{TRequest, TMarker} interface in the Savvyio.Extensions.DependencyInjection.Messaging namespace that defines a generic way to support multiple implementations of a producer/sender channel used for interacting with other subsystems (out-process/inter-application) to do something (e.g., change the state)
- ISubscriber{TRequest, TMarker} interface in the Savvyio.Extensions.DependencyInjection.Messaging namespace that defines a generic way to support multiple implementations of a subscriber/receiver channel used by subsystems to subscribe to messages (typically events) to be made aware of something that has happened
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Messaging namespace that consist of extension methods for the IServiceCollection interface: AddMessageQueue, AddMessageBus

#### Savvyio.Extensions.DependencyInjection.SimpleQueueService

- AmazonCommandQueue{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands namespace that provides a default implementation of the AmazonQueue{TRequest} class tailored for messages holding an ICommand implementation
- AmazonCommandQueueOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.Commands namespace that provides configuration options for AmazonCommandQueue{TMarker}
- AmazonEventBus{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.EventDriven namespace that provides a default implementation of the AmazonBus{TRequest} class tailored for messages holding an IIntegrationEvent implementation
- AmazonEventBusOptions{TMarker} class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService.EventDriven namespace that provides configuration options for AmazonEventBus{TMarker}
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.SimpleQueueService namespace that consist of extension methods for the IServiceCollection interface: AddAmazonCommandQueue, AddAmazonEventBus

#### Savvyio.Extensions.EFCore.Domain.EventSourcing

- ToTracedDomainEvent extension method on the EfCoreTracedAggregateEntityExtensions class in the Savvyio.Extensions.EFCore.Domain.EventSourcing to not interfere with the casing of dictionary keys

## [1.0.0] - 2022-11-09

### Added

#### Savvyio.Commands

- Command record in the Savvyio.Commands namespace that provides a default implementation of the ICommand interface
- CommandDispatcher class in the Savvyio.Commands namespace that provides a default implementation of the ICommandDispatcher interface
- CommandHandler class in the Savvyio.Commands namespace that defines a generic and consistent way of handling Command objects that implements the ICommand interface
- ICommand interface in the Savvyio.Commands namespace that defines a marker interface that specifies an intention to do something (e.g. change the state)
- ICommandDispatcher interface in the Savvyio.Commands namespace that defines a Command dispatcher that uses Fire-and-Forget/In-Only MEP
- ICommandHandler interface in the Savvyio.Commands namespace that defines a handler responsible for objects that implements the ICommand interface
- SavvyioOptionsExtensions class in the Savvyio.Commands namespace that consist of extension methods for the SavvyioOptions class: AddCommandHandler, AddCommandDispatcher

#### Savvyio.Core

- HandlerFactory class in the Savvyio namespace that provides access to factory methods for creating and configuring generic handlers that supports MEP
- HandlerServicesDescriptor class in the Savvyio namespace that provides information, in a developer friendly way, about implementations of the IHandler{TRequest} interface such as name, declared members and what type of request they handle
- IDataSource interface in the Savvyio namespace that defines a marker interface that specifies the actual I/O communication with a source of data
- IHandler interface in the Savvyio namespace that defines a marker interface that specifies a handler
- IIdentity interface in the Savvyio namespace that an identity typically associated with a storage such as a database
- IMetadata interface in the Savvyio namespace that defines a generic way to associate metadata with any type of object
- IMetadataDictionary interface in the Savvyio namespace that defines a generic way to support metadata capabilities
- IRequest interface in the Savvyio namespace that defines a marker interface that specifies a request/model/event
- MetadataDictionary class in the Savvyio namespace that provides a default implementation of the IMetadataDictionary interface
- MetadataExtensions class in the Savvyio namespace that consist of extension methods for the IMetadata interface: GetCausationId, GetCorrelationId, SetCausationId, SetCorrelationId, SetEventId, SetTimestamp, SetMemberType, SaveMetadata, MergeMetadata
- MetadataFactory class in the Savvyio namespace that provides access to factory methods for maintaining metadata in models
- Request record in the Savvyio namespace that represents the base class from which all implementations of the IRequest interface should derive
- SavvyioOptions class in the Savvyio namespace that specifies options that is related to setting up Savvy I/O services
- SavvyioOptionsExtensions class in the Savvyio namespace that consist of extension methods for the SavvyioOptions class: AddDispatchers, AddHandlers
- TaskExtensions class in the Savvyio namespace that consist of extension methods for the Task{T} class: SingleOrDefaultAsync
- IDataStore interface in the Savvyio.Data namespace that defines a marker interface that specifies an abstraction of persistent data access based on the Data Access Object pattern
- IDeletableDataStore interface in the Savvyio.Data namespace that defines a generic way of abstracting deletable data access objects (cruD)
- IPersistentDataStore interface in the Savvyio.Data namespace that defines a generic way of abstracting persistent data access objects (CRUD)
- IReadableDataStore interface in the Savvyio.Data namespace that defines a generic way of abstracting readable data access objects (cRud)
- ISearchableDataStore interface in the Savvyio.Data namespace that defines a generic way of abstracting searchable data access objects (cRud)
- IWritableDataStore interface in the Savvyio.Data namespace that defines a generic way of abstracting writable data access objects (CrUd)
- Dispatcher class in the Savvyio.Dispatchers namespace that represents the base class from which all implementations of the dispatcher concept should derive
- FireForgetDispatcher class in the Savvyio.Dispatchers namespace that provides a generic dispatcher that uses Fire-and-Forget/In-Only MEP
- IDispatcher interface in the Savvyio.Dispatchers namespace that defines a marker interface that specifies a dispatcher that encapsulates how a set of objects interact
- IServiceLocator interface in the Savvyio.Dispatchers namespace that provides a generic way to locate implementations of service objects
- RequestReplyDispatcher class in the Savvyio.Dispatchers namespace that provides a generic dispatcher that uses Request-Reply/In-Out MEP
- ServiceLocator class in the Savvyio.Dispatchers namespace that provides a default implementation of the IServiceLocator interface
- DomainException class in the Savvyio.Domain namespace that is the exception that is thrown when a domain model is not in a valid state
- IDeletableRepository interface in the Savvyio.Domain namespace that defines a generic way of abstracting deletable repositories (cruD)
- IPersistentRepository interface in the Savvyio.Domain namespace that defines a generic way of abstracting persistent repositories (CRUD)
- IReadableRepository interface in the Savvyio.Domain namespace that defines a generic way of abstracting readable repositories (cRud)
- IRepository interface in the Savvyio.Domain namespace that defines a marker interface that specifies an abstraction of persistent data access based on the Repository Pattern
- ISearchableRepository interface in the Savvyio.Domain namespace that defines a generic way of abstracting searchable repositories (cRud)
- IUnitOfWork interface in the Savvyio.Domain namespace that defines a transaction that bundles multiple IRepository{TEntity,TKey}" calls into a single unit
- IWritableRepository interface in the Savvyio.Domain namespace that defines a generic way of abstracting writable repositories (CrUd)
- FireForgetRegistryExtensions class in the Savvyio.Handlers namespace that consist of extension methods for the IFireForgetRegistry{TRequest} interface: RegisterAsync
- IFireForgetActivator interface in the Savvyio.Handlers namespace that specifies a way of invoking Fire-and-Forget/In-Only MEP delegates that handles TRequest
- IFireForgetHandler interface in the Savvyio.Handlers namespace that defines a generic handler that uses Fire-and-Forget/In-Only MEP
- IFireForgetRegistry interface in the Savvyio.Handlers namespace that specifies a Fire-and-Forget/In-Only MEP registry that store delegates responsible of handling type TRequest
- IRequestReplyActivator interface in the Savvyio.Handlers namespace that specifies a way of invoking Request-Reply/In-Out MEP delegates that handles TRequest
- IRequestReplyHandler interface in the Savvyio.Handlers namespace that defines a generic handler that uses Request-Reply/In-Out MEP
- IRequestReplyRegistry interface in the Savvyio.Handlers namespace that specifies a Request-Reply/In-Out MEP registry that store delegates responsible of handling type TRequest
- OrphanedHandlerException class in the Savvyio.Dispatchers namespace that provides the exception that is thrown when an IHandler{TRequest} implementation cannot be resolved
- RequestReplyRegistryExtensions class in the Savvyio.Handlers namespace that consist of extension methods for the IRequestReplyRegistry{TRequest} interface: RegisterAsync

#### Savvyio.Domain

- Aggregate class in the Savvyio.Domain namespace that represents the base class from which all implementations of an Aggregate Root (as specified in Domain Driven Design) should derive
- AggregateRoot class in the Savvyio.Domain namespace that provides a way to cover the pattern of an Aggregate Root as specified in Domain Driven Design
- DomainEvent class in the Savvyio.Domain namespace that provides a default implementation of the IDomainEvent interface
- DomainEventDispatcher class in the Savvyio.Domain namespace that provides a default implementation of the IDomainEventDispatcher interface
- DomainEventDispatcherExtensions class in the Savvyio.Domain namespace that consist of extension methods for the IDomainEventDispatcher interface: RaiseMany, RaiseManyAsync
- DomainEventExtensions class in the Savvyio.Domain namespace that consist of extension methods for the IDomainEvent interface: GetEventId, GetTimestamp
- DomainEventHandler class in the Savvyio.Domain namespace that provides a generic and consistent way of handling Domain Event (as specified in Domain Driven Design) objects that implements the IDomainEvent interface
- Entity class in the Savvyio.Domain namespace that provides a way to cover the pattern of an Entity as specified in Domain Driven Design
- IAggregateRepository interface in the Savvyio.Domain namespace that defines a generic way of abstracting persistent repositories (CRUD) that is optimized for Domain Driven Design
- IAggregateRoot interface in the Savvyio.Domain namespace that defines a marker interface of an Aggregate as specified in Domain Driven Design
- IDomainEvent interface in the Savvyio.Domain namespace that defines a marker interface that specifies something that happened in the domain that you want other parts of the same domain (in-process/inner-application) to be made aware of
- IDomainEventDispatcher interface in the Savvyio.Domain namespace that defines a Domain Event dispatcher that uses Fire-and-Forget/In-Only MEP
- IDomainEventHandler interface in the Savvyio.Domain namespace that specifies a handler responsible for objects that implements the IDomainEvent interface
- IEntity interface in the Savvyio.Domain namespace that defines an Entity as specified in Domain Driven Design
- SavvyioOptionsExtensions class in the Savvyio.Domain namespace that consist of extension methods for the SavvyioOptions class: AddDomainEventHandler, AddDomainEventDispatcher
- SingleValueObject record in the Savvyio.Domain namespace that provides an implementation of ValueObject tailored for handling a single value
- ValueObject record in the Savvyio.Domain namespace that represents an object whose equality is based on the value rather than identity as specified in Domain Driven Design
- ITracedAggregateRepository interface in the Savvyio.Domain.EventSourcing namespace that defines a generic way of abstracting traced read- and writable repositories (CRud) that is optimized for Domain Driven Design
- ITracedAggregateRoot interface in the Savvyio.Domain.EventSourcing namespace that defines an Event Sourcing capable contract of an Aggregate as specified in Domain Driven Design
- ITracedDomainEvent interface in the Savvyio.Domain.EventSourcing namespace that specifies something that happened in the domain that you want other parts of the same domain (in-process/inner-application) to be aware of

#### Savvyio.Domain.EventSourcing

- TracedAggregateRoot class in the Savvyio.Domain.EventSourcing namespace that provides a way to cover the pattern of an Aggregate as specified in Domain Driven Design that is optimized for Event Sourcing
- TracedDomainEvent record in the Savvyio.Domain.EventSourcing namespace that provides a default implementation of something that happened in the domain that you want other parts of the same domain (in-process/inner-application) to be aware of
- TracedDomainEventExtensions class in the Savvyio.Domain.EventSourcing namespace that consist of extension methods for the ITracedDomainEvent interface: SetAggregateVersion, GetAggregateVersion, GetMemberType

#### Savvyio.EventDriven

- IIntegrationEvent interface in the Savvyio.EventDriven namespace that defines a marker interface that specifies something that happened when an Aggregate was successfully persisted and you want other subsystems (out-process/inter-application) to be made aware of
- IIntegrationEventDispatcher interface in the Savvyio.EventDriven namespace that defines an Integration Event dispatcher that uses Fire-and-Forget/In-Only MEP
- IIntegrationEventHandler interface in the Savvyio.EventDriven namespace that specifies a handler responsible for objects that implements the IIntegrationEvent interface
- IntegrationEvent record in the Savvyio.EventDriven namespace that provides a default implementation of of the IIntegrationEvent interface
- IntegrationEventDispatcher class in the Savvyio.EventDriven namespace that provides a default implementation of of the IIntegrationEventDispatcher interface
- IntegrationEventExtensions class in the Savvyio.EventDriven namespace that consist of extension methods for the IIntegrationEvent interface: GetEventId, GetTimestamp, GetMemberType
- IntegrationEventHandler class in the Savvyio.EventDriven namespace that provides a generic and consistent way of handling Integration Event objects that implements the IIntegrationEvent interface
- SavvyioOptionsExtensions class in the Savvyio.EventDriven namespace that consist of extension methods for the SavvyioOptions class: AddIntegrationEventHandler, AddIntegrationEventDispatcher

#### Savvyio.Extensions.Dapper

- DapperDataStore class in the Savvyio.Extensions.Dapper namespace that represents the base class from which all implementations of DapperDataStore{T,TOptions} should derive
- DapperDataSource class in the Savvyio.Extensions.Dapper namespace that provides a default implementation of the IDapperDataSource interface to support the actual I/O communication towards a data store using Dapper
- DapperDataSourceOptions class in the Savvyio.Extensions.Dapper namespace that provides configuration options for IDapperDataSource
- DapperQueryOptions class in the Savvyio.Extensions.Dapper namespace that specifies options that is related to DapperDataStore{T,TOptions}
- IDapperDataSource interface in the Savvyio.Extensions.Dapper namespace that defines a generic way to support the actual I/O communication towards a data store optimized for Dapper

#### Savvyio.Extensions.DapperExtensions

- DapperExtensionsDataStore class in the Savvyio.Extensions.DapperExtensions namespace that provides a default implementation of the DapperDataStore{T,TOptions} class
- DapperExtensionsQueryOptions class in the Savvyio.Extensions.DapperExtensions namespace that provides configuration options for DapperExtensionsDataStore{T}

#### Savvyio.Extensions.DependencyInjection

- IDataSource interface in the Savvyio.Extensions.DependencyInjection namespace that defines a generic way to support multiple implementations that does the actual I/O communication with a source of data
- SavvyioDependencyInjectionOptions class in the Savvyio.Extensions.DependencyInjection namespace that specifies options that is related to setting up Savvy I/O services
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection namespace that consist of extension methods for the IServiceCollection interface: AddDataSource, AddServiceLocator, AddSavvyIO
- ServiceLocatorOptions class in the in the Savvyio.Extensions.DependencyInjection that provides configuration options for IServiceLocator
- IDataStore interface in the Savvyio.Extensions.DependencyInjection.Data namespace that defines a generic way to support multiple implementations of persistent data access based on the Data Access Object pattern
- IDeletableDataStore interface in the Savvyio.Extensions.DependencyInjection.Data namespace that defines a generic way to support multiple implementations of deletable data access objects (cruD)
- IPersistentDataStore interface in the Savvyio.Extensions.DependencyInjection.Data namespace that defines a generic way to support multiple implementations of the actual I/O communication with a data store that is responsible of persisting data (CRUD)
- IReadableDataStore interface in the Savvyio.Extensions.DependencyInjection.Data namespace that defines a generic way to support multiple implementations of readable data access objects (cRud)
- ISearchableDataStore interface in the Savvyio.Extensions.DependencyInjection.Data namespace that defines a generic way to support multiple implementations of searchable data access objects (cRud)
- IWritableDataStore interface in the Savvyio.Extensions.DependencyInjection.Data namespace that defines a generic way to support multiple implementations of writable data access objects (CrUd)
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Data namespace that consist of extension methods for the IServiceCollection interface: AddDataStore
- IDeletableRepository interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations of deletable repositories (cruD)
- IPersistentRepository interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations of persistent repositories (CRUD)
- IReadableRepository interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations of readable repositories (cRud)
- IRepository interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations of persistent data access based on the Repository pattern
- ISearchableRepository interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations of searchable repositories (cRud)
- IUnitOfWork interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations that bundles transactions from multiple IPersistentRepository{TEntity,TKey} calls into a single unit
- IWritableRepository interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations of writable repositories (CrUd)
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Domain namespace that consist of extension methods for the IServiceCollection interface: AddRepository

#### Savvyio.Extensions.DependencyInjection.Dapper

- DapperDataSource class in the Savvyio.Extensions.DependencyInjection.Dapper namespace that provides a default implementation of the IDapperDataSource{TMarker} interface to support the actual I/O communication towards a data store using Dapper
- DapperDataSourceOptions class in the Savvyio.Extensions.DependencyInjection.Dapper namespace that provides configuration options for IDapperDataSource{TMarker}
- IDapperDataSource interface in the Savvyio.Extensions.DependencyInjection.Dapper namespace that defines a generic way to support multiple implementations that does the actual I/O communication towards a data store optimized for Dapper
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Dapper namespace that consist of extension methods for the IServiceCollection interface: AddDapperDataSource, AddDapperDataStore

#### Savvyio.Extensions.DependencyInjection.DapperExtensions

- DapperExtensionsDataStore class in the Savvyio.Extensions.DependencyInjection.DapperExtensions namespace that provides a default implementation of the IPersistentDataStore{T,TOptions,TMarker} interface to support multiple implementations that is tailored for Plain Old CLR Objects (POCO) usage by DapperExtensions
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Dapper namespace that consist of extension methods for the IServiceCollection interface: AddDapperExtensionsDataStore

#### Savvyio.Extensions.DependencyInjection.Domain

- IAggregateRepository interface in the Savvyio.Extensions.DependencyInjection.Domain namespace that defines a generic way to support multiple implementations of persistent repositories (CRUD) that is optimized for Domain Driven Design
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Domain namespace that consist of extension methods for the IServiceCollection interface: AddAggregateRepository
- ITracedAggregateRepository interface in the Savvyio.Extensions.DependencyInjection.Domain.EventSourcing namespace that defines a generic way to support multiple implementations traced read- and writable repositories (CRud) that is optimized for Domain Driven Design
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.Domain.EventSourcing namespace that consist of extension methods for the IServiceCollection interface: AddTracedAggregateRepository

#### Savvyio.Extensions.DependencyInjection.EFCore

- DefaultEfCoreDataStore class in the Savvyio.Extensions.DependencyInjection.EFCore namespace that provides a default implementation of the IPersistentDataStore{T,TOptions,TMarker} interface to support multiple implementations that serves as an abstraction layer before the actual I/O communication with a source of data using Microsoft Entity Framework Core
- EfCoreDataSource class in the Savvyio.Extensions.DependencyInjection.EFCore namespace that provides a default implementation of the IEfCoreDataSource{TMarker} interface to support multiple implementations that does the actual I/O communication with a source of data using Microsoft Entity Framework Core
- EfCoreDataSourceOptions class in the Savvyio.Extensions.EFCore namespace that provides configuration options for IEfCoreDataStore{TMarker}
- EfCoreDbContext class in the Savvyio.Extensions.DependencyInjection.EFCore namespace that provides a default implementation of the DbContext class to support Savvy I/O extensions of Microsoft Entity Framework Core in multiple implementations
- EfCoreRepository class in the Savvyio.Extensions.DependencyInjection.EFCore namespace that provides a default implementation of the IPersistentRepository{TEntity,TKey,TMarker} interface to support multiple implementations that serves as an abstraction layer before the actual I/O communication towards a data store using Microsoft Entity Framework Core
- EfCoreServiceOptions class in the Savvyio.Extensions.DependencyInjection.EFCore namespace that provides configuration options for Microsoft Dependency Injection
- IEfCoreDataSource interface in the Savvyio.Extensions.DependencyInjection.EFCore namespace that defines a generic way to support multiple implementations that does the actual I/O communication towards a data store using Microsoft Entity Framework Core
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.EFCore namespace that consist of extension methods for the IServiceCollection interface: AddEfCoreDataSource, AddEfCoreRepository, AddEfCoreDataStore, AddDefaultEfCoreDataStore

#### Savvyio.Extensions.DependencyInjection.EFCore.Domain

- EfCoreAggregateDataSource class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain namespace that provides an implementation of the EfCoreDataSource that is optimized for Domain Driven Design and the concept of Aggregate Root
- EfCoreAggregateRepository class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain namespace that provides an implementation of the EfCoreRepository{TEntity,TKey} that is optimized for Domain Driven Design
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain namespace that consist of extension methods for the IServiceCollection interface: AddEfCoreAggregateDataSource, AddEfCoreAggregateRepository

#### Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing

- EfCoreTracedAggregateRepository class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing namespace that provides an implementation of the EfCoreTracedAggregateRepository{TEntity,TKey} that is optimized for Domain Driven Design and Event Sourcing
- ServiceCollectionExtensions class in the Savvyio.Extensions.DependencyInjection.EFCore.Domain.EventSourcing namespace that consist of extension methods for the IServiceCollection interface: AddEfCoreTracedAggregateRepository

#### Savvyio.Extensions.Dispatchers

- IMediator interface in the Savvyio.Extensions namespace that defines a mediator to encapsulate requests (Fire-and-Forget/In-Only) and request/response (Request-Reply/In-Out) message exchange patterns
- Mediator class in the Savvyio.Extensions namespace that provides a default implementation of the IMediator interface
- SavvyioOptionsExtensions class in the Savvyio.Extensions namespace that consist of extension methods for the SavvyioOptions class: AddMediator, UseAutomaticDispatcherDiscovery, UseAutomaticHandlerDiscovery

#### Savvyio.Extensions.EFCore

- DefaultEfCoreDataStore class in the Savvyio.Extensions.EFCore namespace that provides a default implementation of the EfCoreDataStore{T,TOptions} class
- EfCoreDataSource class in the Savvyio.Extensions.EFCore namespace that provides a default implementation of the IEfCoreDataSource interface to support the actual I/O communication towards a data store using Microsoft Entity Framework Core
- EfCoreDataSourceOptions class in the Savvyio.Extensions.EFCore namespace that provides configuration options for IEfCoreDataStore
- EfCoreDataStore class in the Savvyio.Extensions.EFCore namespace that represents the base class from which all implementations of EfCoreDataStore{T,TOptions} should derive
- EfCoreDbContext class in the Savvyio.Extensions.EFCore namespace that provides a default implementation of the DbContext class to support Savvy I/O extensions of Microsoft Entity Framework Core in multiple implementations
- EfCoreQueryOptions class in the Savvyio.Extensions.EFCore namespace that provides configuration options that is related to DefaultEfCoreDataStore{T}
- EfCoreRepository class in the Savvyio.Extensions.EFCore namespace that provides a default implementation of the IPersistentRepository{TEntity,TKey,TMarker} interface to serve as an abstraction layer before the actual I/O communication towards a data store using Microsoft Entity Framework Core
- IEfCoreDataStore interface in the Savvyio.Extensions.EFCore namespace that defines a generic way to support the actual I/O communication with a source of data - tailored to Microsoft Entity Framework Core

#### Savvyio.Extensions.EFCore.Domain

- DomainEventDispatcherExtensions class in the Savvyio.Extensions.EFCore.Domain namespace that consist of extension methods for the IDomainEventDispatcher interface: RaiseMany, RaiseManyAsync
- EfCoreAggregateDataSource class in the Savvyio.Extensions.EFCore.Domain namespace that provides an implementation of the EfCoreDataSource that is optimized for Domain Driven Design and the concept of Aggregate Root
- EfCoreAggregateRepository class in the Savvyio.Extensions.EFCore.Domain namespace that provides an implementation of the EfCoreRepository{TEntity,TKey} that is optimized for Domain Driven Design

#### Savvyio.Extensions.EFCore.Domain.EventSourcing

- EfCoreTracedAggregateEntity class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace that provides a generic way for EF Core to surrogate and support an implementation of ITracedAggregateRoot{TKey}
- EfCoreTracedAggregateEntityExtensions class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace that consist of extension methods for the EfCoreTracedAggregateEntity{TEntity,TKey} class: ToTracedDomainEvent
- EfCoreTracedAggregateEntityOptions class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace that specifies configuration options for EfCoreTracedAggregateEntity
- EfCoreTracedAggregateRepository class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace that provides an implementation of the EfCoreTracedAggregateRepository{TEntity,TKey} that is optimized for Domain Driven Design and Event Sourcing
- ModelBuilderExtensions class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace that consist of extension methods for the IServiceCollection interface: AddEventSourcing
- TracedDomainEventExtensions class in the Savvyio.Extensions.EFCore.Domain.EventSourcing namespace that consist of extension methods for the ITracedDomainEvent interface: ToByteArray

#### Savvyio.Queries

- IQuery interface in the Savvyio.Queries namespace that defines a marker interface that specifies something that returns data
- IQueryDispatcher interface in the Savvyio.Queries namespace that defines a Query dispatcher that uses Request-Reply/In-Out MEP
- IQueryHandler interface in the Savvyio.Queries namespace that defines a handler responsible for objects that implements the IQuery interface
- Query record in the Savvyio.Queries namespace that provides a default implementation of the IQuery{TResult} interface
- QueryDispatcher class in the Savvyio.Queries namespace that provides a default implementation of the IQueryDispatcher interface
- QueryHandler class in the Savvyio.Queries namespace that defines a generic and consistent way of handling Query objects that implements the IQuery interface
- SavvyioOptionsExtensions class in the Savvyio.Queries namespace that consist of extension methods for the SavvyioOptions class: AddQueryHandler, AddQueryDispatcher

[6.0.1]: https://github.com/codebeltnet/savvyio/compare/v6.0.0...v6.0.1
[6.0.0]: https://github.com/codebeltnet/savvyio/compare/v5.0.13...v6.0.0
[5.0.13]: https://github.com/codebeltnet/savvyio/compare/v5.0.12...v5.0.13
[5.0.12]: https://github.com/codebeltnet/savvyio/compare/v5.0.11...v5.0.12
[5.0.11]: https://github.com/codebeltnet/savvyio/compare/v5.0.10...v5.0.11
[5.0.10]: https://github.com/codebeltnet/savvyio/compare/v5.0.9...v5.0.10
[5.0.9]: https://github.com/codebeltnet/savvyio/compare/v5.0.8...v5.0.9
[5.0.8]: https://github.com/codebeltnet/savvyio/compare/v5.0.7...v5.0.8
[5.0.7]: https://github.com/codebeltnet/savvyio/compare/v5.0.6...v5.0.7
[5.0.6]: https://github.com/codebeltnet/savvyio/compare/v5.0.5...v5.0.6
[5.0.5]: https://github.com/codebeltnet/savvyio/compare/v5.0.4...v5.0.5
[5.0.4]: https://github.com/codebeltnet/savvyio/compare/v5.0.3...v5.0.4
[5.0.3]: https://github.com/codebeltnet/savvyio/compare/v5.0.2...v5.0.3
[5.0.2]: https://github.com/codebeltnet/savvyio/compare/v5.0.1...v5.0.2
[5.0.1]: https://github.com/codebeltnet/savvyio/compare/v5.0.0...v5.0.1
[5.0.0]: https://github.com/codebeltnet/savvyio/compare/v4.4.2...v5.0.0
[4.4.2]: https://github.com/codebeltnet/savvyio/compare/v4.4.1...v4.4.2
[4.4.1]: https://github.com/codebeltnet/savvyio/compare/v4.4.0...v4.4.1
[4.4.0]: https://github.com/codebeltnet/savvyio/compare/v4.3.0...v4.4.0
[4.3.0]: https://github.com/codebeltnet/savvyio/compare/v4.2.0...v4.3.0
[4.2.0]: https://github.com/codebeltnet/savvyio/compare/v4.1.1...v4.2.0
[4.1.1]: https://github.com/codebeltnet/savvyio/compare/v4.1.0...v4.1.1
[4.1.0]: https://github.com/codebeltnet/savvyio/compare/v4.0.3...v4.1.0
[4.0.3]: https://github.com/codebeltnet/savvyio/compare/v4.0.2...v4.0.3
[4.0.2]: https://github.com/codebeltnet/savvyio/compare/v4.0.1...v4.0.2
[4.0.1]: https://github.com/codebeltnet/savvyio/compare/v4.0.0...v4.0.1
[4.0.0]: https://github.com/codebeltnet/savvyio/compare/v3.0.0...v4.0.0
[3.0.0]: https://github.com/codebeltnet/savvyio/compare/2.2.0...v3.0.0
[2.2.0]: https://github.com/codebeltnet/savvyio/compare/2.1.0...2.2.0
[2.1.0]: https://github.com/codebeltnet/savvyio/compare/2.0.0...2.1.0
[2.0.0]: https://github.com/codebeltnet/savvyio/compare/1.1.0...2.0.0
[1.1.0]: https://github.com/codebeltnet/savvyio/compare/1.0.0...1.1.0
[1.0.0]: https://github.com/codebeltnet/savvyio/releases/tag/1.0.0
