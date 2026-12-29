def dart_string:
  if contains("'") or test("[\r\n]") then @json | gsub("\\$"; "\\$")
  elif contains("$") or contains("\\") then "r'\(.)'"
  else "'\(.)'"
  end;

def fields($indent):
  to_entries[] |
  if .key == "git" then
    "    git: Git(",
    (.value | fields("      ")),
    "    ),"
  else
    "\($indent)\(.key): \(.value | dart_string),"
  end;

"// Generated from CiEnvironments.json. Do not edit.",
"// dart format off",
"// coverage:ignore-file",
"",
"import 'package:cucumber_ci_environment/src/ci_environment.dart';",
"",
"/// CI templates in detection order.",
"const ciEnvironments = [",
(.[] | "  CiEnvironment(", fields("    "), "  ),"),
"];"
