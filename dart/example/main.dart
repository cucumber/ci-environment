import 'dart:convert';
import 'dart:io';

import 'package:cucumber_ci_environment/cucumber_ci_environment.dart';

void main() {
  final ci = detectCiEnvironment(Platform.environment);
  stdout.writeln(jsonEncode(ci));
}
