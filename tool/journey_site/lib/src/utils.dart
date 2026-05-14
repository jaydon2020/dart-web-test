import 'dart:io';
import 'dart:isolate';

import 'package:path/path.dart' as path;

final String repositoryRoot = () {
  final packageConfigPath = path.fromUri(Isolate.packageConfigSync);
  final maybeRoot = path.dirname(path.dirname(packageConfigPath));
  if (!File(path.join(maybeRoot, 'pubspec.yaml')).existsSync()) {
    throw StateError('Run this command from inside the repository.');
  }
  return maybeRoot;
}();

String get siteOutputDirectoryPath => path.join(repositoryRoot, '_site');

String normalizeBasePath(String value) {
  var normalized = value.trim();
  if (normalized.isEmpty) return '/';
  if (!normalized.startsWith('/')) normalized = '/$normalized';
  if (!normalized.endsWith('/')) normalized = '$normalized/';
  return normalized;
}

String normalizeSiteUrl(String value) {
  var normalized = value.trim();
  while (normalized.endsWith('/')) {
    normalized = normalized.substring(0, normalized.length - 1);
  }
  return normalized;
}

Future<int> runProcess(
  String executable,
  List<String> arguments, {
  String? workingDirectory,
}) async {
  final process = await Process.start(
    executable,
    arguments,
    workingDirectory: workingDirectory,
    mode: ProcessStartMode.inheritStdio,
    runInShell: true,
  );
  return process.exitCode;
}

Future<int> installJasprCliIfNecessary() {
  return runProcess(Platform.resolvedExecutable, [
    'pub',
    'global',
    'activate',
    'jaspr_cli',
    '^0.23.0',
  ]);
}
