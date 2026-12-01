import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:meshcore_open/helpers/message_search_queries.dart';

// Frozen pre-extraction algorithm. Owner runs both against exactly this corpus.
List<String> legacy(String query, List<Map<String, String>> maps) {
  final variants = <String>{query.toLowerCase()};
  for (final map in maps) {
    final buffer = StringBuffer();
    for (final rune in query.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(map[char] ?? char);
    }
    final encoded = buffer.toString().toLowerCase();
    if (encoded.trim().length >= 3) { variants.add(encoded); }
  }
  return variants.toList(growable: false);
}
void main() {
  final maps = [
    {'П': 'P', 'р': 'r', 'и': 'i', 'в': 'v', 'е': 'e', 'т': 't', 'Ж': 'Zh'},
    {'П': 'P', 'р': 'r', 'и': 'i', 'в': 'v', 'е': 'e', 'т': 't', 'Ж': 'J'},
  ];
  const corpus = ['Привет!', 'Ж', 'Ж😀', '  ПРИВЕТ  ', 'A B!', '15 00 aa', 'other text'];
  for (final query in corpus) {
    if (jsonEncode(legacy(query, maps)) != jsonEncode(buildMessageSearchQueries(query, maps: maps))) {
      throw StateError('Query preparation changed for $query');
    }
  }
  int run(List<String> Function(String) build) {
    final elapsed = Stopwatch()..start();
    var count = 0;
    for (var i = 0; i < 40000; i++) { count += build(corpus[i % corpus.length]).length; }
    elapsed.stop();
    stdout.writeln(jsonEncode({'variants': count, 'elapsedUs': elapsed.elapsedMicroseconds}));
    return count;
  }
  stdout.writeln('corpus=${sha256.convert(utf8.encode(jsonEncode([corpus, maps])))}');
  stdout.writeln('legacy');
  final before = run((query) => legacy(query, maps));
  stdout.writeln('shared');
  final after = run((query) => buildMessageSearchQueries(query, maps: maps));
  if (before != after) { throw StateError('Variant counts differ'); }
}
