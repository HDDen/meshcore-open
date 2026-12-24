# Active repository instructions

These are the rules explicitly retained by the owner after revoking the previous
AGENTS.md instructions. Historical copies are reference material, not active rules.
The source/documentation map is [CLAUDE.md](CLAUDE.md).

## Reading, private boundaries and contribution

- Read these instructions once per context. Use CLAUDE.md as the task map and
  open only the guides/sections relevant to the task. Do not load whole archives
  by default; historical reports are background, not current contracts.
- Use rg with bounded reads/outputs. Source and focused tests establish behavior.
- Keep private/premium internals inside lib_serv. Its documentation entry point
  is lib_serv/docs/README.md; do not copy private implementation details into
  public guides or public source comments.
- Public glue required by private-module features must not identify the feature
  through function/method names, variables, fields, invoked bridge/helper names,
  comments, error messages or logs. Use neutral identifiers and opaque diagnostic
  codes. Keep explanatory names, error/log texts, logging and revealing tests/docs
  in lib_serv; public stubs must remain neutral. Review the public diff for these
  clues before handing changes to the owner.
- Read CONTRIBUTING.md for branch/PR work, not for every small local edit.
  Explicit owner authorization takes precedence over generic contributor rules.
- Do not contact upstream or publish messages/issues/comments without explicit
  owner authorization.

## Efficient use of context

- Start from the task map, then locate the relevant symbols with rg and read
  their implementations and focused tests. Expand to other files when a concrete
  dependency or unresolved question requires it; avoid broad repository dumps.
- Bound output to the needed functions or sections. If output is truncated,
  narrow the next query instead of repeating the same large read. With rg, use
  directory paths and -g file filters rather than shell-dependent path globs.
- Reuse findings within the current task. Re-read when files changed, context
  was lost, or an assumption needs verification. Do not repeatedly load guides
  whose relevant contracts have already been established.
- Before changing a shared contract, trace every affected producer and consumer,
  including native/platform code and release tooling. Context economy must
  preserve verification of the full affected path and its existing invariants.
- Keep progress and final responses proportional to the request. Report changes,
  evidence, remaining limits and required owner commands without repeating prior
  explanations. Do not create additional instruction files or duplicate guides
  solely to save context.

## Development style

- Follow flutter_lints and standard Dart naming: lowerCamelCase, UpperCamelCase
  and snake_case as appropriate.
- Use Material widgets and const constructors where appropriate. Keep screens
  simple; prefer StatelessWidget and Consumer when they fit the state model.
- Preserve unrelated changes; keep edits focused on the requested behavior.

## Owner runs development commands

- The agent prepares code, tests, benchmarks and golden-generation scripts, but
  never runs tests, flutter analyze, formatting, dependency installation/update,
  localization or other generators, builds, benchmarks or golden generation.
- Never make commits.
- Give the owner focused preparation/verification commands when needed and state
  what was not run. Do not claim tests passed without the owner's results.
- Do not run or suggest dart format: the owner handles formatting independently.
- Read-only source inspection, file/link checks and git diff --check are allowed.

## Regression coverage

- Cover intentionally changed behavior and the existing invariants that must
  survive it. Use meaningful regression cases rather than mirroring implementation.
- Keep a failing behavior case and the preserved invariants reviewable with the fix;
  the owner executes the tests and reports results.

## Formats, performance and fork isolation

- Before changing wire formats, codecs or packet deduplication, freeze the existing
  behavior with golden tests on a fixed corpus. The owner validates the unchanged
  baseline before the implementation change; do not generate expected values from
  the changed implementation and treat them as proof of compatibility.
- Compare performance before/after with the same script and corpus. The agent
  prepares the benchmark; the owner runs it. Do not claim measured improvements
  without results.
- Put fork-specific mechanisms in focused helper files, including connector and
  UI behavior. Keep upstream-owned files to minimal calls/adapters instead of
  embedding feature implementations; preserve this boundary when extending them
  to reduce future upstream merge conflicts.
- Keep private-feature helpers in lib_serv. Public helpers are only for necessary
  host integration and follow the neutral naming/diagnostic rules above.
- chat_screen.dart, channel_chat_screen.dart and map_screen.dart have mixed line
  endings. Edit byte-safely; never normalize or format the entire files.

## Documentation maintenance

- Update the relevant current guide when user-facing behavior or a documented
  mechanism changes. Keep prerequisites, limitations and failure cases accurate.
- CLAUDE.md remains a short source/documentation index. Update a pointer only
  when the map changes; do not append implementation diaries, command tables
  or test transcripts.
- Keep user guidance in documentation/ and wire/codec specifications in their
  existing canonical references. Separate current contracts from historical
  evidence; consult archives only when needed.

## Sensitive and temporary information

- Do not save secrets, credentials, private keys, personal data or temporary/debug
  details in agent memory, instructions, documentation or test fixtures.
- Use synthetic test data; replace real identifiers/keys with newly generated
  fixture values rather than copying data from a user's node or logs.
