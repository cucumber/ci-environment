final _variable = RegExp(r'\$\{([^/}]+)(?:/([^}]*)/([^}]*))?\}');
final _reference = RegExp(r'\\(\d+)');

/// Expands a CI template or returns `null` if a substitution fails.
String? evaluate(String? expression, Map<String, String> env) {
  if (expression == null) return null;

  final result = StringBuffer();
  var start = 0;
  for (final variable in _variable.allMatches(expression)) {
    final value = _lookup(variable[1]!, env);
    if (value == null || value.isEmpty) return null;

    result.write(expression.substring(start, variable.start));
    if (variable[2] case final pattern?) {
      final match = RegExp('^(?:$pattern)\$').firstMatch(value);
      if (match == null) return null;
      result.write(
        variable[3]!.replaceAllMapped(
          _reference,
          (ref) => match[int.parse(ref[1]!)] ?? '',
        ),
      );
    } else {
      result.write(value);
    }
    start = variable.end;
  }
  result.write(expression.substring(start));
  return result.isEmpty ? null : result.toString();
}

String? _lookup(String name, Map<String, String> env) {
  if (!name.contains('*')) return env[name];

  final pattern = RegExp('^${name.replaceAll('*', '.*')}\$');
  return env[env.keys.where(pattern.hasMatch).firstOrNull];
}
