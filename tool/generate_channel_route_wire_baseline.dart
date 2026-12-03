import 'dart:convert';
import 'dart:io';

import 'channel_route_wire_corpus.dart';

void main(List<String> args) {
  final rows = {
    for (final sample in channelRouteWireCorpus())
      sample.id: legacyChannelRouteWire(sample),
  };
  final literal = const JsonEncoder.withIndent('  ').convert(rows);
  if (args.contains('--write')) {
    final file = File('test/fixtures/channel_route_wire_baseline.json');
    file.parent.createSync(recursive: true);
    file.writeAsStringSync('$literal\n');
    stdout.writeln('Wrote ${rows.length} cases to ${file.path}');
  } else {
    stdout.writeln(literal);
  }
}
