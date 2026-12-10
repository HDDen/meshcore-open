import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/MCOtxt/mcotxt.dart' as mct;

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_MCT_TABLES');

void main() {
  test('export unchanged MCOtxt generation zero tables for native decoding', () {
    final seed = jsonDecode(File('../MCOimg-Windows-shell-extension/tests/fixtures/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final files = Directory('lib/MCOtxt').listSync(recursive: true).whereType<File>()
      .where((file) => file.path.endsWith('.dart')).toList()..sort((a, b) => a.path.compareTo(b.path));
    final digests = <String, String>{};
    for (final file in files) {
      final path = file.path.replaceAll('\\', '/');
      final digest = sha256.convert(file.readAsBytesSync()).toString();
      expect(digest, (seed['sources'] as Map)[path], reason: 'Source differs from frozen seed: $path');
      digests[path] = digest;
    }
    expect(mct.MCOtxtModelRegistry.generations, [0]);
    final set = mct.MCOtxtModelRegistry.setFor(0)!;
    expect(set.models.map((model) => model.id).toSet(), mct.MCOtxtLanguageId.values.toSet());
    final out = StringBuffer('// GENERATED from frozen Dart MCOtxt generation 0. Do not edit.\n#pragma once\n#include <array>\n#include <cstddef>\n#include <cstdint>\nnamespace mcoimg::mct_tables {\n');
    for (final entry in digests.entries) { out.writeln('// ${entry.key} SHA256 ${entry.value}'); }
    void array(String name, Iterable<int> values) {
      final list = values.toList();
      out.writeln('inline constexpr std::array<std::uint32_t, ${list.length}> $name{{');
      for (var start = 0; start < list.length; start += 12) {
        out.writeln('  ${list.skip(start).take(12).map((value) => '${value}u').join(', ')},');
      }
      out.writeln('}};');
    }
    for (final id in mct.MCOtxtLanguageId.values) {
      final model = set.modelFor(id)!;
      expect(model.primarySymbols.length, lessThanOrEqualTo(32));
      expect(model.extensionSymbols.length, lessThanOrEqualTo(32));
      expect(model.top4.length, model.symbolCount);
      expect(model.startTop4.length, 4); expect(model.punctStartTop4.length, 4);
      array('${id.name}_primary', model.primarySymbols);
      array('${id.name}_extension', model.extensionSymbols);
      array('${id.name}_start', model.startTop4);
      array('${id.name}_punct', model.punctStartTop4);
      array('${id.name}_top', model.top4.expand((row) => row));
      array('${id.name}_upper', model.lowercaseToUppercase.entries.expand((entry) => [entry.key, entry.value]));
    }
    array('punctuation', mct.MCOtxtPunctuation.symbols);
    out.writeln('struct Model { const std::uint32_t *primary, *extension, *start, *punct, *top, *upper; std::size_t primary_count, extension_count, upper_count; };');
    out.writeln('inline constexpr std::array<Model, 7> models{{');
    for (final id in mct.MCOtxtLanguageId.values) {
      final n = id.name;
      out.writeln('  {${n}_primary.data(), ${n}_extension.data(), ${n}_start.data(), ${n}_punct.data(), ${n}_top.data(), ${n}_upper.data(), ${n}_primary.size(), ${n}_extension.size(), ${n}_upper.size() / 2},');
    }
    out.writeln('}};\n}');
    final header = out.toString();
    final target = File('../MCOimg-Windows-shell-extension/src/decoder/generated/mcotxt_tables.h');
    if (target.existsSync()) {
      expect(target.readAsStringSync(), header, reason: 'Existing generated MCOtxt tables differ; do not overwrite a validated baseline');
    } else {
      target.parent.createSync(recursive: true);
      target.writeAsStringSync(header, flush: true);
    }
    // ignore: avoid_print
    print('Exported seven unchanged MCOtxt models and punctuation; native tests still required.');
  }, skip: !_enabled);
}
