# Repository instructions

## Scope and reading
- Flutter sources: `lib/`; tests: `test/`; native runners: platform folders.
- Read this file once per context. Use [CLAUDE.md](CLAUDE.md) as a small task map,
  then open only relevant sections. Do not load entire guides or archives by
  default. Search with `rg`; use bounded reads and outputs.
- Code and focused tests establish behavior; historical reports are background.
- Keep private/premium internals inside `lib_serv`. Its entry point is
  `lib_serv/docs/README.md`; do not copy private details into public guides.

## Owner runs commands
- The agent writes changes, tests and benchmarks, but never runs tests,
  `flutter analyze`, `dart format`, `flutter pub get`, `flutter gen-l10n`,
  other generators, builds or benchmark/golden-generation commands. Never commit.
- End each change with exact preparation and focused verification commands for
  the owner, and state that they were not run. Explain whether generation is
  needed. Do not claim a passing result without the owner's evidence.
- Read-only source inspection, file/link checks and `git diff --check` are allowed.
- Owner authorization in this conversation takes precedence over generic
  contributor instructions. Read CONTRIBUTING.md for branch/PR work, not for
  every small local edit. Do not contact upstream without explicit authorization.

## Editing and verification design
- Preserve unrelated edits. Use Flutter lints, Material widgets, const constructors
  and standard Dart naming; prefer simple widgets and focused helpers.
- Fork-specific mechanisms belong in helpers. `chat_screen.dart`,
  `channel_chat_screen.dart` and `map_screen.dart` have mixed line endings:
  edit byte-safely; never normalize or format whole files.
- Add regression coverage for changed behavior and preserve existing invariants.
  Protocol/codec/dedup changes and performance refactors have additional gates:
  [development workflow](documentation/development-workflow.md).
- Wire values come from `lib/connector/meshcore_protocol.dart`; consult
  [protocol reference](documentation/ble-protocol.md) for protocol work.
  Decode packed path metadata and use each path's hash width, not a fixed stride.
- Saved-data/offline and recovery behavior is documented in
  [connections](documentation/scanner-and-connection.md) and
  [offline mode](documentation/offline-mode.md); preserve explicit cancellation.

## Documentation and memory
- Update the relevant current guide when behavior changes. CLAUDE.md is an index:
  add or correct a pointer there only when the documentation/source map changes.
  Do not append implementation diaries, command tables or test transcripts.
- Keep user guidance in `documentation/`; wire specifications in their existing
  canonical references. Keep historical evidence separate from current behavior.
- Use agentmemory manually only when useful and available. Do not store secrets,
  credentials, personal data or temporary logs. If needed memory is unavailable,
  continue from repository evidence and mention that limitation.
