import 'package:collection/collection.dart';
import 'package:jaspr_content/jaspr_content.dart';

import '../util.dart';

class NavigationSection {
  const NavigationSection({
    required this.title,
    required this.links,
  });

  final String title;
  final List<NavigationLink> links;
}

class NavigationLink {
  const NavigationLink({
    required this.title,
    required this.href,
    this.meta,
  });

  final String title;
  final String href;
  final String? meta;
}

List<NavigationSection> buildNavigation(List<Page> pages) {
  final journalPosts = pages
      .where((page) => page.data.page['layout'] == 'journal')
      .sortedBy((page) => page.data.page['publishDate'] as String? ?? '')
      .toList()
      .reversed;

  return [
    const NavigationSection(
      title: 'Overview',
      links: [
        NavigationLink(title: 'Home', href: '/'),
        NavigationLink(title: 'About', href: '/about/'),
      ],
    ),
    const NavigationSection(
      title: 'Proposal',
      links: [
        NavigationLink(title: 'Project', href: '/project/'),
      ],
    ),
    NavigationSection(
      title: 'Weekly Logs',
      links: [
        const NavigationLink(title: 'Journal index', href: '/journal/'),
        for (final post in journalPosts)
          NavigationLink(
            title: pageTitle(post),
            href: post.url,
            meta: post.data.page['week'] is String
                ? 'Week ${post.data.page['week']}'
                : null,
          ),
      ],
    ),
    const NavigationSection(
      title: 'Reports',
      links: [
        NavigationLink(title: 'Reports home', href: '/reports/'),
      ],
    ),
    const NavigationSection(
      title: 'Resources',
      links: [
        NavigationLink(title: 'Resources', href: '/resources/'),
      ],
    ),
  ];
}
