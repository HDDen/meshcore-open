import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/message_search_queries.dart';

void main() {
  test('query preparation preserves original case-insensitive and profile variants', () {
    final maps = [
      {'П': 'P', 'р': 'r', 'и': 'i', 'в': 'v', 'е': 'e', 'т': 't'},
      {'П': 'P', 'р': 'r', 'и': 'i', 'в': 'v', 'е': 'e', 'т': 't'},
    ];
    expect(buildMessageSearchQueries('Привет!', maps: maps), ['привет!', 'privet!']);
    expect(buildMessageSearchQueries('A B!', maps: const []), ['a b!']);
    expect(buildMessageSearchQueries('Ж😀', maps: [{'Ж': 'Zh', '😀': 'X'}]), ['ж😀', 'zhx']);
    expect(buildMessageSearchQueries('Ж', maps: [{'Ж': 'Z'}]), ['ж']);
    expect(buildMessageSearchQueries('Ж', maps: [{'Ж': 'Z'}], minimumLength: 1), ['ж', 'z']);
  });
}
