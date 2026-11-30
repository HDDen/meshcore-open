import 'dart:io';

/// Owner-run baseline dump. Does not rewrite expectations or repository files.
Future<void> main() async {
  final result = await Process.run(
    Platform.isWindows ? 'flutter.bat' : 'flutter',
    [
      'test',
      'test/storage/shared_history_dedup_baseline_test.dart',
      '--reporter=expanded',
      '--dart-define=MCO_SHARED_HISTORY_BASELINE_DUMP=true',
    ],
    runInShell: Platform.isWindows,
  );
  stdout.write(result.stdout);
  stderr.write(result.stderr);
  exitCode = result.exitCode;
}
