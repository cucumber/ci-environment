import 'dart:convert';
import 'dart:io';

import 'package:cucumber_ci_environment/src/ci_environment.dart';
import 'package:cucumber_ci_environment/src/ci_environments.g.dart';
import 'package:cucumber_ci_environment/src/variable_expression.dart';

/// Returns the first CI build identified by [env] or `null` if none matches.
///
/// Pass [Platform.environment] to detect the current build.
CiEnvironment? detectCiEnvironment(Map<String, String> env) {
  for (final template in ciEnvironments) {
    final url = evaluate(template.url, env);
    if (url == null) continue;

    return CiEnvironment(
      name: template.name,
      url: url,
      buildNumber: evaluate(template.buildNumber, env),
      git: _detectGit(template, env),
    );
  }
  return null;
}

Git? _detectGit(CiEnvironment template, Map<String, String> env) {
  final git = template.git;
  final remote = evaluate(git?.remote, env);
  if (remote == null) return null;

  final head = template.name == 'GitHub Actions' ? _pullRequestHead(env) : null;
  final revision = head ?? evaluate(git?.revision, env);
  if (revision == null) return null;

  return Git(
    remote: remote.replaceFirstMapped(_credentials, (match) => match[1]!),
    revision: revision,
    branch: evaluate(git?.branch, env),
    tag: evaluate(git?.tag, env),
  );
}

final _credentials = RegExp(r'^((?:[a-zA-Z][\w+.-]*:)?//)[^/?#]*@');

String? _pullRequestHead(Map<String, String> env) {
  final path = env['GITHUB_EVENT_PATH'];
  if (env['GITHUB_EVENT_NAME'] != 'pull_request' || path == null) return null;

  try {
    final event = jsonDecode(File(path).readAsStringSync());
    if (event case {
      'pull_request': {'head': {'sha': final String sha}},
    } when sha.isNotEmpty) {
      return sha;
    }
  } on FileSystemException {
    return null;
  } on FormatException {
    return null;
  }
  return null;
}
