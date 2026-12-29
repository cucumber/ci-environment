import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final source = await File('../CiEnvironments.json').readAsString();
  final definitions = (jsonDecode(source) as List<Object?>)
      .cast<Map<String, Object?>>();
  final output = StringBuffer('''
// Generated from CiEnvironments.json. Do not edit.
// dart format off
// coverage:ignore-file

import 'package:cucumber_ci_environment/src/ci_environment.dart';

/// CI templates in detection order.
const ciEnvironments = [
''');
  for (final definition in definitions) {
    output.writeln('  CiEnvironment(');
    for (final entry in definition.entries) {
      if (entry.value case final Map<String, Object?> git) {
        output.writeln('    git: Git(');
        for (final field in git.entries) {
          output.writeln('      ${field.key}: ${_quote(field.value)},');
        }
        output.writeln('    ),');
      } else {
        output.writeln('    ${entry.key}: ${_quote(entry.value)},');
      }
    }
    output.writeln('  ),');
  }
  output.writeln('];');
  await File('lib/src/ci_environments.g.dart').writeAsString(output.toString());
}

String _quote(Object? value) {
  final text = value! as String;
  if (text.contains("'")) return jsonEncode(text).replaceAll(r'$', r'\$');
  return text.contains(r'$') ? "r'$text'" : "'$text'";
}
