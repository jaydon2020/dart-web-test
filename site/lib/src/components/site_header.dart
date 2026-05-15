import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_content/jaspr_content.dart';

import '../util.dart';

class SiteHeader extends StatelessComponent {
  const SiteHeader({super.key});

  @override
  Component build(BuildContext context) {
    final currentUrl = context.page.url;

    return header(classes: 'site-header', [
      div(classes: 'site-header-inner', [
        a(
          classes: 'brand',
          href: withBasePath('/'),
          [
            span(classes: 'brand-mark', [Component.text('AGL')]),
            span(classes: 'brand-text', [
              span(classes: 'brand-title', [Component.text('Bluetooth')]),
              span(classes: 'brand-subtitle', [
                Component.text('Integration Guide'),
              ]),
            ]),
          ],
        ),
        nav(classes: 'top-nav', [
          _HeaderLink(
            title: 'Guide',
            href: '/project/',
            active:
                currentUrl.startsWith('/project') ||
                currentUrl.startsWith('/getting-started') ||
                currentUrl.startsWith('/architecture') ||
                currentUrl.startsWith('/bluez'),
          ),
          _HeaderLink(
            title: 'Journal',
            href: '/journal/',
            active: currentUrl.startsWith('/journal'),
          ),
          _HeaderLink(
            title: 'Reports',
            href: '/reports/',
            active: currentUrl.startsWith('/reports'),
          ),
          _HeaderLink(
            title: 'Resources',
            href: '/resources/',
            active: currentUrl.startsWith('/resources'),
          ),
          _HeaderLink(
            title: 'About',
            href: '/about/',
            active: currentUrl.startsWith('/about'),
          ),
        ]),
        form(
          classes: 'header-search',
          action: withBasePath('/search/'),
          method: FormMethod.get,
          [
            span(
              classes: 'search-icon',
              attributes: {'aria-hidden': 'true'},
              [],
            ),
            input(
              classes: 'search-input',
              type: InputType.search,
              name: 'q',
              attributes: {
                'placeholder': 'Search document',
                'aria-label': 'Search the site',
              },
            ),
            span(classes: 'search-shortcut', [Component.text('Ctrl K')]),
            button(
              classes: 'search-button',
              type: ButtonType.submit,
              attributes: {'aria-label': 'Submit search'},
              [Component.text('Go')],
            ),
          ],
        ),
        button(
          classes: 'menu-button',
          type: ButtonType.button,
          attributes: {
            'aria-label': 'Open navigation',
            'aria-controls': 'site-sidenav',
            'data-menu-toggle': '',
          },
          [
            span([]),
            span([]),
            span([]),
          ],
        ),
      ]),
    ]);
  }
}

class _HeaderLink extends StatelessComponent {
  const _HeaderLink({
    required this.title,
    required this.href,
    required this.active,
  });

  final String title;
  final String href;
  final bool active;

  @override
  Component build(BuildContext context) {
    return a(
      classes: active ? 'top-nav-link active' : 'top-nav-link',
      href: withBasePath(href),
      [Component.text(title)],
    );
  }
}
