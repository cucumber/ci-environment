import 'dart:convert';
import 'dart:io';

import 'package:cucumber_ci_environment/cucumber_ci_environment.dart';
import 'package:test/test.dart';

void main() {
  for (final file in Directory(
    '../testdata/src',
  ).listSync().whereType<File>()) {
    if (!file.path.endsWith('.txt')) continue;

    test('detects ${file.uri.pathSegments.last}', () async {
      final env = <String, String>{};
      for (final line in await file.readAsLines()) {
        final separator = line.indexOf('=');
        if (separator < 0) continue;
        env[line.substring(0, separator)] = line.substring(separator + 1);
      }
      final expected = await File('${file.path}.json').readAsString();
      expect(detectCiEnvironment(env)?.toJson(), jsonDecode(expected));
    });
  }

  test('requires a complete build URL', () {
    expect(
      detectCiEnvironment({'GITHUB_SERVER_URL': 'https://github.com'}),
      isNull,
    );
  });

  test('uses the first matching server', () {
    final ci = detectCiEnvironment({
      'BUILD_BUILDURI': 'azure',
      'BUILD_URL': 'jenkins',
    });
    expect(ci?.toJson(), {'name': 'Azure Pipelines', 'url': 'azure'});
  });

  for (final (remote, expected) in [
    ('ssh://user:password@host/repo', 'ssh://host/repo'),
    ('https://token@host/repo', 'https://host/repo'),
    ('git@host:owner/repo.git', 'git@host:owner/repo.git'),
  ]) {
    test('sanitizes $remote', () {
      final ci = detectCiEnvironment({
        'BUILD_URL': 'https://jenkins/job/1',
        'GIT_URL': remote,
        'GIT_COMMIT': 'abc',
      });
      expect(ci?.git?.remote, expected);
    });
  }

  group('GitHub pull requests', () {
    const env = {
      'GITHUB_SERVER_URL': 'https://github.com',
      'GITHUB_REPOSITORY': 'owner/repo',
      'GITHUB_RUN_ID': '42',
      'GITHUB_EVENT_NAME': 'pull_request',
      'GITHUB_SHA': 'merge',
    };

    test('falls back to GITHUB_SHA without an event path', () {
      expect(detectCiEnvironment(env)?.git?.revision, 'merge');
    });

    for (final content in [null, '{', '{}']) {
      test('falls back to GITHUB_SHA for event file: $content', () async {
        final dir = await Directory.systemTemp.createTemp();
        addTearDown(() => dir.delete(recursive: true));
        final file = File('${dir.path}/event.json');
        if (content != null) await file.writeAsString(content);
        final ci = detectCiEnvironment({
          ...env,
          'GITHUB_EVENT_PATH': file.path,
        });
        expect(ci?.git?.revision, 'merge');
      });
    }
  });
}
