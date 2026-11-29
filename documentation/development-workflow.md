# Development workflow

[AGENTS.md](../AGENTS.md) defines agent execution limits. Commands below are for
the owner; agents prepare code and report commands without executing them.
[CONTRIBUTING.md](../CONTRIBUTING.md) covers upstream branch/PR requirements and
review. An explicitly authorized local fork task does not require opening an
upstream issue or sending messages to maintainers.

## Verification by change

- Behavior changes: add regression tests for new behavior and preserve invariants.
- Wire formats (MCMP coder/model, MCOtxt planner, channel envelopes) and packet
  deduplication: freeze current output against a fixed corpus before refactoring.
  Prepare a pure-Dart generator in `tool/` and literal byte-for-byte goldens.
  The owner runs it and commits the unchanged-code green baseline separately;
  only then change the implementation. Agents never generate or commit baseline
  results themselves. Do not replace expected bytes merely to make a failure pass.
- Performance work: owner measures before/after with the same script/corpus:
  `dart --packages=.dart_tool/package_config.json <script>`. UI timings require
  device DevTools; test counts or faster compilation do not prove runtime gains.
- Visible changes: owner checks the device/platform; automated tests do not prove
  radio interoperability. Preserve platform limits and document unverified cases.
- Documentation-only changes: file/link/content checks, not a Flutter build.

## Commands to give the owner

From the app root, use focused tests and analysis as appropriate:

```powershell
flutter test test/path/to/changed_behavior_test.dart
flutter analyze
```

Use `flutter test --exclude-tags=slow` for the broad non-codec suite. Slow MCOimg
codec tests are tagged in `dart_test.yaml`; codec changes still need the full
suite, including `flutter test --tags=slow`. The owner chooses the final scope.

For ARB changes, give `flutter gen-l10n` before verification and request a Hot
Restart/relaunch for UI inspection. Do not hand-edit generated localization Dart.
For dependency/platform work, provide required `flutter pub get`, formatting,
generation and build commands explicitly, but never run them as the agent.
Private-module commands use that module's working directory and docs.

## Documentation ownership

User behavior: [feature index](README.md). Agent navigation: [task map](../CLAUDE.md).
Wire protocol: [BLE/companion reference](ble-protocol.md), with values checked
against `lib/connector/meshcore_protocol.dart`. Existing `docs/` codec/protocol
specifications remain normative; do not summarize away formulas or packet layouts.
Private implementation/release/licensing notes remain inside `lib_serv`.

Update one current section with the final behavior, prerequisites, failure cases
and relevant tests. Keep old experiments, merge stages and test transcripts in
history. Do not append them to AGENTS.md or the task map. Preserve useful failure
modes, security boundaries and tested/untested status when condensing a guide.
