import 'package:args/command_runner.dart';

import 'src/commands/build.dart';
import 'src/commands/check_all.dart';
import 'src/commands/serve.dart';

class JourneySiteCommandRunner extends CommandRunner<int> {
  JourneySiteCommandRunner()
    : super(
        'dart run journey_site',
        "Tooling for Jaydon's AGL Bluetooth Integration docs site.",
      ) {
    addCommand(BuildSiteCommand());
    addCommand(CheckAllCommand());
    addCommand(ServeSiteCommand());
  }
}
