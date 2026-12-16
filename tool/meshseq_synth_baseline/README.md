# Previous PCM implementation

Source snapshot immediately before the individual 128-instrument recipe port.
The synth import of the unchanged codec is adjusted for this directory; the
snapshot's percussion implementation is retained separately. This directory is
used only by `tool/meshseq_synth_benchmark.dart`, never by the application.

Compare both engines on the same approved sequence corpus and frame count.
PCM checksums intentionally differ: the audio is being corrected. CPU time
must be measured by the owner; the agent has not run the benchmark.
