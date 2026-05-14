import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:path/path.dart' as path;

import '../utils.dart';

class ServeSiteCommand extends Command<int> {
  ServeSiteCommand() {
    argParser
      ..addOption(
        'port',
        defaultsTo: '8080',
        help: 'Port for the local dev server.',
      )
      ..addOption(
        'base-path',
        defaultsTo: '/',
        help: 'Base path to use while serving.',
      )
      ..addFlag(
        'release',
        defaultsTo: false,
        help: 'Serve with release compilers.',
      );
  }

  @override
  String get description => 'Serve the site locally.';

  @override
  String get name => 'serve';

  @override
  Future<int> run() async {
    final cliExitCode = await installJasprCliIfNecessary();
    if (cliExitCode != 0) return cliExitCode;

    final port = argResults?['port'] as String;
    final basePath = normalizeBasePath(argResults?['base-path'] as String);
    final release = argResults?['release'] as bool? ?? false;
    final siteUrl = 'http://localhost:$port';

    return runProcess(
      Platform.resolvedExecutable,
      [
        'pub',
        'global',
        'run',
        'jaspr_cli:jaspr',
        'serve',
        '--port=$port',
        '--dart-define=SITE_URL=$siteUrl',
        '--dart-define=BASE_PATH=$basePath',
        '--dart-define=PRODUCTION=false',
        if (release) '--release',
      ],
      workingDirectory: path.join(repositoryRoot, 'site'),
    );
  }
}
