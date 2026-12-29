import 'package:cucumber_ci_environment/src/variable_expression.dart';
import 'package:test/test.dart';

void main() {
  test('substitutes capture groups in order of reference', () {
    final result = evaluate(
      r'hello-${VAR1}-${VAR2/(.*) (.*)/\2-\1}-world',
      {'VAR1': 'amazing', 'VAR2': 'gorgeous beautiful'},
    );
    expect(result, 'hello-amazing-beautiful-gorgeous-world');
  });

  test('matches the entire variable name for wildcards', () {
    expect(
      evaluate(r'${GO_SCM_*_PR_URL}', {'GO_SCM_REPO_PR_URL_SUFFIX': 'url'}),
      isNull,
    );
  });

  test('omits an empty value', () {
    expect(evaluate(r'${BRANCH}', {'BRANCH': ''}), isNull);
  });
}
