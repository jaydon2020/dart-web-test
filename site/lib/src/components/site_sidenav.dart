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
      form(
        classes: 'sidenav-search',
        action: withBasePath('/search/'),
        method: FormMethod.get,
        [
          input(
            classes: 'search-input',
            type: InputType.search,
            name: 'q',
            attributes: {
              'placeholder': 'Search',
              'aria-label': 'Search the site',
            },
          ),
        ],
      ),
      nav(classes: 'sidenav-nav', [
        for (final navSection in sections)
          section(classes: 'sidenav-section', [
            h2(classes: 'sidenav-heading', [Component.text(navSection.title)]),
            ul(classes: 'sidenav-list', [
              for (final link in navSection.links)
                li([
                  a(
                    classes: sameUrl(currentUrl, link.href)
                        ? 'sidenav-link active'
                        : 'sidenav-link',
                    href: withBasePath(link.href),
                    [
                      span([Component.text(link.title)]),
                      if (link.meta case final meta?)
                        span(classes: 'sidenav-meta', [Component.text(meta)]),
                    ],
                  ),
                ]),
            ]),
          ]),
      ]),
    ]);
  }
}
