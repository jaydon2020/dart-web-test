import 'package:jaspr_content/jaspr_content.dart';

import '../util.dart';

class BasePathExtension implements PageExtension {
  const BasePathExtension();

  @override
  Future<List<Node>> apply(Page page, List<Node> nodes) async =>
      nodes.map(_rewriteNode).toList(growable: false);

  Node _rewriteNode(Node node) {
    return switch (node) {
      TextNode() || ComponentNode() => node,
      ElementNode(:final tag, :final attributes, :final children) =>
        ElementNode(
          tag,
          _rewriteAttributes(attributes),
          children?.map(_rewriteNode).toList(growable: false),
        ),
    };
  }

  Map<String, String> _rewriteAttributes(Map<String, String> attributes) {
    final rewritten = Map<String, String>.of(attributes);
    for (final attribute in const ['href', 'src', 'action']) {
      if (rewritten[attribute] case final value?
          when value.startsWith('/') && !value.startsWith('//')) {
        rewritten[attribute] = withBasePath(value);
      }
    }
    return rewritten;
  }
}
