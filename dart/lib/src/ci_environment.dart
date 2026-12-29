/// A build on a continuous integration server.
final class CiEnvironment {
  /// Describes a build by its server [name] and build [url].
  const CiEnvironment({
    required this.name,
    required this.url,
    this.buildNumber,
    this.git,
  });

  /// The name of the CI server.
  final String name;

  /// The URL of the build.
  final String url;

  /// The build number assigned by the CI server.
  final String? buildNumber;

  /// The Git checkout used for the build.
  final Git? git;

  /// Returns the build as JSON.
  Map<String, Object> toJson() => {
    'name': name,
    'url': url,
    'buildNumber': ?buildNumber,
    'git': ?git?.toJson(),
  };
}

/// The Git repository and revision used for a build.
final class Git {
  /// Describes the [revision] checked out from [remote].
  const Git({
    required this.remote,
    required this.revision,
    this.branch,
    this.tag,
  });

  /// The remote URL without embedded credentials.
  final String remote;

  /// The commit SHA.
  final String revision;

  /// The branch being built.
  final String? branch;

  /// The tag being built.
  final String? tag;

  /// Returns the checkout as JSON.
  Map<String, String> toJson() => {
    'remote': remote,
    'revision': revision,
    'branch': ?branch,
    'tag': ?tag,
  };
}
