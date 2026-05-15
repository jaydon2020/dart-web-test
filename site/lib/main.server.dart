import 'package:jaspr/server.dart';
import 'package:jaspr_content/jaspr_content.dart';
import 'package:jaspr_content/theme.dart';
import 'package:path/path.dart' as path;

import 'main.server.options.dart';
import 'src/extensions/base_path_extension.dart';
import 'src/extensions/journey_heading_anchors_extension.dart';
import 'src/layouts/home_layout.dart';
import 'src/layouts/journal_layout.dart';
import 'src/layouts/journey_layout.dart';
import 'src/outputs/search_index_output.dart';
import 'src/util.dart';

void main() {
  final options = defaultServerOptions;
  Jaspr.initializeApp(
    options: ServerOptions(
      clientId: options.clientId == null
          ? null
          : clientIdWithBasePath(options.clientId!),
      clients: options.clients,
      stylesId: options.stylesId == null
          ? null
          : clientIdWithBasePath(options.stylesId!),
      styles: options.styles,
    ),
  );

  final contentDirectory = path.join(siteSrcDirectoryPath, 'content');

  runApp(
    ContentApp.custom(
      eagerlyLoadAllPages: true,
      loaders: [
        FilesystemLoader(
          contentDirectory,
          filterExtensions: const {'.md', '.html'},
        ),
      ],
      configResolver: PageConfig.all(
        dataLoaders: [
          FilesystemDataLoader(path.join(siteSrcDirectoryPath, 'data')),
        ],
        parsers: const [
          MarkdownParser(),
          HtmlParser(),
        ],
        extensions: [
          const JourneyHeadingAnchorsExtension(),
          const BasePathExtension(),
        ],
        layouts: const [
          HomeLayout(),
          JourneyLayout(),
          JournalLayout(),
        ],
        secondaryOutputs: const [
          SearchIndexOutput(),
        ],
        theme: const ContentTheme.none(),
      ),
    ),
  );
}
