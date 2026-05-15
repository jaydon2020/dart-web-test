import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_content/jaspr_content.dart';

import '../models/navigation.dart';
import '../util.dart';

class SiteSidenav extends StatelessComponent {
  const SiteSidenav({super.key});

  @override
  Component build(BuildContext context) {
    final currentUrl = context.page.url;
    final sections = buildNavigation(context.pages);

    return aside(id: 'site-sidenav', classes: 'site-sidenav', [
      button(
        classes: 'sidenav-collapse-button',
        type: ButtonType.button,
        attributes: {
          'aria-label': 'Collapse navigation',
          'aria-controls': 'site-sidenav',
          'aria-expanded': 'true',
          'data-sidenav-collapse': '',
        },
        [
          span([]),
        ],
      ),
      nav(classes: 'sidenav-nav', [
        for (final navSection in sections)
          details(
            classes: 'sidenav-section',
            open: _sectionIsOpen(currentUrl, navSection),
            [
              summary(classes: 'sidenav-heading', [
                span([Component.text(navSection.title)]),
              ]),
              ul(classes: 'sidenav-list', [
                for (final link in navSection.links)
                  li([
                    a(
                      classes: _isActive(currentUrl, link.href)
                          ? _classesFor(link, active: true)
                          : _classesFor(link),
                      href: withBasePath(link.href),
                      [
                        span([Component.text(link.title)]),
                        if (link.meta case final meta?)
                          span(classes: 'sidenav-meta', [Component.text(meta)]),
                      ],
                    ),
                  ]),
              ]),
            ],
          ),
      ]),
      div(classes: 'sidenav-footer', [
        p([Component.text('Draft GSoC 2026 documentation')]),
        a(
          classes: 'jaspr-credit',
          href: 'https://jaspr.site/',
          attributes: {
            'target': '_blank',
            'rel': 'noopener noreferrer',
            'aria-label': 'Built with Jaspr',
          },
          [
            const JasprBadge.darkTwoTone(), // Dark background, blue icon, light text
          ],
        ),
      ]),
    ]);
  }

  bool _isActive(String currentUrl, String href) {
    if (href.contains('#')) return false;
    return sameUrl(currentUrl, href);
  }

  bool _sectionIsOpen(String currentUrl, NavigationSection section) {
    return section.links.any(
      (navLink) =>
          sameUrl(currentUrl, navLink.href) ||
          sameUrl(currentUrl, navLink.href.split('#').first),
    );
  }

  String _classesFor(NavigationLink link, {bool active = false}) {
    return [
      'sidenav-link',
      if (link.level > 0) 'nested',
      if (active) 'active',
    ].join(' ');
  }
}
