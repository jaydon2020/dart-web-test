import 'dart:convert';

import 'package:html/parser.dart' as html;
import 'package:jaspr/server.dart';
import 'package:jaspr_content/jaspr_content.dart';
import 'package:markdown/markdown.dart' as markdown;

import '../util.dart';

class SearchIndexOutput implements SecondaryOutput {
  const SearchIndexOutput();

  @override
  Pattern get pattern => RegExp(r'^index\.md$');

  @override
  String createRoute(String route) => '/search-index.json';

  @override
  Component build(Page page) {
    return Builder(
      builder: (context) {
        final documents = context.pages
            .where(_includePage)
            .map(_indexPage)
            .toList(growable: false);

        context.setHeader('Content-Type', 'application/json');
        context.setStatusCode(200, responseBody: jsonEncode(documents));
        return Component.text('');
      },
    );
  }

  bool _includePage(Page page) {
    if (page.data.page['search'] == false) return false;
    if (page.url.startsWith('/search')) return false;
    if (page.url.startsWith('/404')) return false;
    if (page.path.startsWith('_')) return false;
    return page.path.endsWith('.md') || page.path.endsWith('.html');
  }

  Map<String, Object?> _indexPage(Page page) {
    final data = page.data.page;

    return {
      'title': pageTitle(page),
      'description': pageDescription(page),
      'url': page.url,
      'section': pageSection(page),
      'week': data['week'],
      'publishDate': data['publishDate'],
      'text': _normalizeText(_plainText(page.content)),
    };
  }

  String _plainText(String content) {
    final document = markdown.Document(
      encodeHtml: false,
      extensionSet: markdown.ExtensionSet.gitHubFlavored,
    );
    final nodes = document.parseLines(content.split('\n'));
    final htmlText = markdown.HtmlRenderer().render(nodes);
    return html.parseFragment(htmlText).text ?? '';
  }

  String _normalizeText(String value) =>
      value.replaceAll(RegExp(r'\s+'), ' ').trim();
}
