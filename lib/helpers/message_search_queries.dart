// Prepare once per query; matching individual messages does not expand maps.
List<String> buildMessageSearchQueries(String query, {
  required Iterable<Map<String, String>> maps, int minimumLength = 3,
}) {
  final variants = <String>{query.toLowerCase()};
  for (final map in maps) {
    final buffer = StringBuffer();
    for (final rune in query.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(map[char] ?? char);
    }
    final encoded = buffer.toString().toLowerCase();
    if (encoded.trim().length >= minimumLength) { variants.add(encoded); }
  }
  return variants.toList(growable: false);
}
