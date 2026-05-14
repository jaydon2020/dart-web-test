import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:io/io.dart' as io;
import 'package:path/path.dart' as path;

import '../utils.dart';

class BuildSiteCommand extends Command<int> {
  BuildSiteCommand() {
    argParser
      ..addOption(
        'site-url',
        help: 'Absolute public site URL, without a trailing slash.',
      )
      ..addOption(
        'base-path',
        defaultsTo: '/',
        help: 'Base path for GitHub Pages project sites.',
      )
      ..addFlag(
        'release',
        defaultsTo: false,
        help: 'Build with release optimizations.',
      );
  }

  @override
  String get description => 'Build the static site.';

  @override
  String get name => 'build';

  @override
  Future<int> run() async {
    final rawSiteUrl = argResults?['site-url'] as String?;
    if (rawSiteUrl == null || rawSiteUrl.trim().isEmpty) {
      usageException('Missing required option: --site-url');
    }

    final siteUrl = normalizeSiteUrl(rawSiteUrl);
    final basePath = normalizeBasePath(argResults?['base-path'] as String);
    final release = argResults?['release'] as bool? ?? false;

    final cliExitCode = await installJasprCliIfNecessary();
    if (cliExitCode != 0) return cliExitCode;

    final buildExitCode = await runProcess(
      Platform.resolvedExecutable,
      [
        'pub',
        'global',
        'run',
        'jaspr_cli:jaspr',
        'build',
        '--sitemap-domain=$siteUrl',
        '--dart-define=SITE_URL=$siteUrl',
        '--dart-define=BASE_PATH=$basePath',
        '--dart-define=PRODUCTION=$release',
      ],
      workingDirectory: path.join(repositoryRoot, 'site'),
    );
    if (buildExitCode != 0) return buildExitCode;

    final jasprOutput = path.join(repositoryRoot, 'site', 'build', 'jaspr');
    final outputDirectory = siteOutputDirectoryPath;

    if (!Directory(jasprOutput).existsSync()) {
      stderr.writeln('Jaspr output was not found at $jasprOutput.');
      return 1;
    }

    final output = Directory(outputDirectory);
    if (output.existsSync()) {
      output.deleteSync(recursive: true);
    }
    io.copyPathSync(jasprOutput, outputDirectory);

    File(path.join(outputDirectory, '.nojekyll')).writeAsStringSync('');
    _cleanDeployOutput(outputDirectory, siteUrl: siteUrl);
    _move404File(outputDirectory);

    return 0;
  }

  void _cleanDeployOutput(String outputDirectory, {required String siteUrl}) {
    for (final entryName in const [
      '.build.manifest',
      '.dart_tool',
      'packages',
    ]) {
      final entity = Directory(path.join(outputDirectory, entryName));
      if (entity.existsSync()) {
        entity.deleteSync(recursive: true);
        continue;
      }

      final file = File(path.join(outputDirectory, entryName));
      if (file.existsSync()) file.deleteSync();
    }

    final clientScript = File(
      path.join(outputDirectory, 'main.client.dart.js'),
    );
    if (clientScript.existsSync()) {
      final script = clientScript.readAsStringSync();
      clientScript.writeAsStringSync(
        script.replaceAll(RegExp(r'\s*//# sourceMappingURL=[^\r\n]*\s*$'), ''),
      );
    }

    _cleanSitemap(outputDirectory, siteUrl: siteUrl);
  }

  void _cleanSitemap(String outputDirectory, {required String siteUrl}) {
    final sitemap = File(path.join(outputDirectory, 'sitemap.xml'));
    if (!sitemap.existsSync()) return;

    final excludedLocations = {
      '$siteUrl/404',
      '$siteUrl/search-index.json',
    };
    final urlBlockPattern = RegExp(r'\s*<url>.*?</url>', dotAll: true);
    final cleaned = sitemap.readAsStringSync().replaceAllMapped(
      urlBlockPattern,
      (
        match,
      ) {
        final block = match.group(0)!;
        for (final location in excludedLocations) {
          if (block.contains('<loc>$location</loc>')) return '';
        }
        return block;
      },
    );

    sitemap.writeAsStringSync(cleaned);
  }

  void _move404File(String outputDirectory) {
    final directory404 = Directory(path.join(outputDirectory, '404'));
    final file404 = File(path.join(directory404.path, 'index.html'));
    if (!file404.existsSync()) return;

    file404.copySync(path.join(outputDirectory, '404.html'));
    directory404.deleteSync(recursive: true);
  }
}
