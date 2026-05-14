import 'dart:io';

import 'package:args/command_runner.dart';

import '../utils.dart';

class CheckAllCommand extends Command<int> {
  @override
  String get description => 'Run formatting, analysis, and a sample build.';

  @override
  String get name => 'check-all';

  @override
  Future<int> run() async {
    final checks = [
      (
        name: 'format',
        command: Platform.resolvedExecutable,
        args: ['format', '-o', 'none', 'site', 'tool'],
      ),
      (
        name: 'analyze',
        command: Platform.resolvedExecutable,
        args: ['analyze'],
      ),
      (
        name: 'build',
        command: Platform.resolvedExecutable,
        args: [
          'run',
          'journey_site',
          'build',
          '--site-url',
          'https://example.github.io/example',
          '--base-path',
          '/example/',
          '--release',
        ],
      ),
    ];

    for (final check in checks) {
      stdout.writeln('Running ${check.name}...');
      final exitCode = await runProcess(check.command, check.args);
      if (exitCode != 0) return exitCode;
    }

    return 0;
  }
}
