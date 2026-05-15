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
    this.level = 0,
  });

  final String title;
  final String href;
  final String? meta;
  final int level;
}

List<NavigationSection> buildNavigation(List<Page> pages) {
  final journalPosts = pages
      .where((page) => page.data.page['layout'] == 'journal')
      .sortedBy((page) => page.data.page['publishDate'] as String? ?? '')
      .toList()
      .reversed;

  return [
    const NavigationSection(
      title: 'Guide',
      links: [
        NavigationLink(title: 'Overview', href: '/project/'),
        NavigationLink(title: 'Getting started', href: '/getting-started/'),
        NavigationLink(title: 'Architecture', href: '/architecture/'),
        NavigationLink(
          title: 'Verify functionality of BlueZ stack',
          href: '/bluez/',
        ),
        NavigationLink(
          title: 'Generic Access Profile',
          href: '/bluez/gap/',
          level: 1,
          meta: 'GAP',
        ),
        NavigationLink(
          title: 'Generic Attribute Profile',
          href: '/bluez/gatt/',
          level: 1,
          meta: 'GATT',
        ),
        NavigationLink(
          title: 'Human Interface Device over GATT Profile',
          href: '/bluez/hogp/',
          level: 1,
          meta: 'HOGP',
        ),
        NavigationLink(
          title: 'Advanced Audio Distribution Profile',
          href: '/bluez/a2dp/',
          level: 1,
          meta: 'A2DP',
        ),
        NavigationLink(
          title: 'Audio/Video Remote Control Profile',
          href: '/bluez/avrcp/',
          level: 1,
          meta: 'AVRCP',
        ),
        NavigationLink(
          title: 'Hands-Free Profile',
          href: '/bluez/hfp/',
          level: 1,
          meta: 'HFP',
        ),
        NavigationLink(
          title: 'Headset Profile',
          href: '/bluez/hsp/',
          level: 1,
          meta: 'HSP',
        ),
        NavigationLink(
          title: 'Object Push Profile',
          href: '/bluez/opp/',
          level: 1,
          meta: 'OPP',
        ),
        NavigationLink(
          title: 'File Transfer Profile',
          href: '/bluez/ftp/',
          level: 1,
          meta: 'FTP',
        ),
        NavigationLink(
          title: 'Phone Book Access Profile',
          href: '/bluez/pbap/',
          level: 1,
          meta: 'PBAP',
        ),
        NavigationLink(
          title: 'Message Access Profile',
          href: '/bluez/map/',
          level: 1,
          meta: 'MAP',
        ),
        NavigationLink(
          title: 'Personal Area Networking Profile',
          href: '/bluez/pan/',
          level: 1,
          meta: 'PAN',
        ),
        NavigationLink(
          title: 'Human Interface Device Profile',
          href: '/bluez/hid/',
          level: 1,
          meta: 'HID',
        ),
        NavigationLink(
          title: 'Device ID Profile',
          href: '/bluez/did/',
          level: 1,
          meta: 'DID',
        ),
      ],
    ),
    NavigationSection(
      title: 'Journey',
      links: [
        const NavigationLink(title: 'Journal', href: '/journal/'),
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
        NavigationLink(title: 'Reports', href: '/reports/'),
      ],
    ),
    const NavigationSection(
      title: 'Resources',
      links: [
        NavigationLink(title: 'Resources', href: '/resources/'),
        NavigationLink(title: 'About', href: '/about/'),
      ],
    ),
  ];
}
