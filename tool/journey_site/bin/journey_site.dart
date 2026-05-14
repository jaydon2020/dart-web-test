import 'dart:io';

import 'package:journey_site/journey_site.dart';

Future<void> main(List<String> arguments) async {
  final runner = JourneySiteCommandRunner();
  final exitCode = await runner.run(arguments) ?? 0;
  exitCode == 0 ? exit(0) : exit(exitCode);
}
