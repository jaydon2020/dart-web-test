import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_content/jaspr_content.dart';

import '../util.dart';

class JourneyHeadingAnchorsExtension implements PageExtension {
  const JourneyHeadingAnchorsExtension({this.maxHeaderDepth = 3});

  final int maxHeaderDepth;

  static final _headerRegex = RegExp(r'^h(\d)$', caseSensitive: false);

  @override
  Future<List<Node>> apply(Page page, List<Node> nodes) async {
    return [
      ComponentNode(Document.head(children: [Style(styles: _styles)])),
      for (final node in nodes) _processNode(node),
    ];
  }

  Node _processNode(Node node) {
    if (node is! ElementNode) return node;

    final depth = _headerRegex.firstMatch(node.tag)?.group(1);
    if (depth == null) return _processChildren(node);

    final level = int.parse(depth);
    if (level < 1 || level > maxHeaderDepth) return node;

    final id = node.attributes['id'];
    if (id == null) return node;

    if (node.attributes['class']?.contains('no_anchors') ?? false) {
      return node;
    }

    return ElementNode(
      node.tag,
      {...node.attributes, 'anchor': 'true'},
      [
        ElementNode('span', {}, node.children),
        ComponentNode(
          Builder(
            builder: (context) =>
                a(href: withBasePath('${context.page.url}#$id'), [
                  Component.text('#'),
                ]),
          ),
        ),
      ],
    );
  }

  Node _processChildren(Node node) {
    return switch (node) {
      ElementNode(:final tag, :final attributes, :final children) =>
        ElementNode(tag, attributes, children?.map(_processNode).toList()),
      _ => node,
    };
  }

  List<StyleRule> get _styles => [
    css(':is(h1, h2, h3, h4, h5, h6)[anchor="true"]', [
      css('&').styles(
        display: Display.flex,
        alignItems: AlignItems.baseline,
        gap: Gap.column(0.5.rem),
      ),
      css('> a').styles(
        textDecoration: TextDecoration.none,
        opacity: 0,
        fontSize: 0.8.em,
        transition: Transition('opacity', duration: 300.ms),
      ),
      css('&:hover > a').styles(opacity: 0.8),
      css('& > a:hover').styles(opacity: 1),
    ]),
  ];
}
