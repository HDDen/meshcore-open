# Pinned meshseq reference

Unmodified meshseq 1.0.0, codec revision 4, from upstream commit
`b6d3bd3d0bb806ae0de4eea20dd1321f6ce0872d`.
Origin: https://github.com/gurton-thego/meshseq.
MIT attribution and license are retained in `LICENSE`.
`reference-manifest.json` records SHA256 for every copied upstream file.

These are reference inputs for the native Dart integration, not registered
application assets. `site/sq1-player.js` is the original decoder and Web Audio
synth; `site/sq1-embed.html` is its offline native WebView wrapper.
`test-vectors.json` contains upstream expectations and rejection cases;
`tests/check-vectors.js` validates them without an audio device or dependencies.

The owner runs `node tool/meshseq_reference_baseline.cjs --write` from the
application root to freeze additional text-token, timing and datagram behavior.
It refuses to overwrite an existing baseline. Then run the same command without
`--write`. Neither command invokes Flutter, changes the application, sends LoRa
traffic, plays sound, or contacts a service. Preserve these inputs across the
implementation; never replace expected results with a changed decoder's output.
