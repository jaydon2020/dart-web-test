import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_content/jaspr_content.dart';

import '../components/site_header.dart';
import '../components/site_sidenav.dart';
import '../util.dart';

class JourneyLayout extends PageLayoutBase {
  const JourneyLayout();

  @override
  Pattern get name => 'journey';

  @override
  Iterable<Component> buildHead(Page page) sync* {
    yield* super.buildHead(page);
    yield const meta(
      name: 'viewport',
      content: 'width=device-width, initial-scale=1',
    );
    yield meta(
      attributes: {'property': 'og:url'},
      content: '$siteUrl${page.url}',
    );
    yield link(
      rel: 'stylesheet',
      href: withBasePath('/assets/css/site.css'),
    );
    yield RawText(
      '<script>window.__JOURNEY_BASE_PATH__ = '
      '${jsonEncode(normalizedBasePath)};</script>',
    );
    yield script(
      src: withBasePath('/assets/js/site.js'),
      attributes: {'defer': ''},
    );
  }

  @override
  Component buildBody(Page page, Component child) {
    return Component.fragment([
      const Document.body(attributes: {'class': 'docs-site'}),
      a(
        id: 'skip-to-content',
        href: '#main-content',
        [Component.text('Skip to content')],
      ),
      const SiteHeader(),
      div(classes: 'site-shell', [
        const SiteSidenav(),
        main_(
          id: 'main-content',
          classes: 'content-shell',
          [
            buildDocumentTools(page),
            article(classes: articleClasses(page), [
              buildPageHeader(page),
              div(classes: 'content-body', [child]),
            ]),
          ],
        ),
      ]),
      const footer(classes: 'site-footer', [
        span([Component.text('Built with Dart, Jaspr, and steady notes.')]),
      ]),
    ]);
  }

  Component buildDocumentTools(Page page) {
    return div(classes: 'doc-tools', [
      div(classes: 'breadcrumbs', [
        a(href: withBasePath('/'), [Component.text('Home')]),
        span([Component.text('/')]),
        span([Component.text(pageTitle(page))]),
      ]),
    ]);
  }

  Component buildPageHeader(Page page) {
    final description = pageDescription(page);
    final updated = page.data.page['updated'];
    final docId = page.data.page['docId'];
    final revision = page.data.page['revision'];

    return header(classes: 'page-header', [
      div(classes: 'section-label', [Component.text(pageSection(page))]),
      h1([Component.text(pageTitle(page))]),
      div(classes: 'doc-actions', [
        a(classes: 'doc-action primary', href: withBasePath('/resources/'), [
          span(classes: 'doc-action-icon download-icon', []),
          span([Component.text('Download')]),
        ]),
        div(classes: 'doc-meta', [
          if (updated is String && updated.isNotEmpty)
            buildMetaItem(
              iconClass: 'calendar-icon',
              label: 'Updated',
              value: displayDate(updated),
            ),
          if (docId is String && docId.isNotEmpty)
            buildMetaItem(
              iconClass: 'document-icon',
              label: 'Document',
              value: docId,
            ),
          if (revision is String && revision.isNotEmpty)
            buildMetaItem(
              iconClass: 'revision-icon',
              label: 'Revision',
              value: revision,
            ),
        ]),
      ]),
      if (description.isNotEmpty) p([Component.text(description)]),
    ]);
  }

  Component buildMetaItem({
    required String iconClass,
    required String label,
    required String value,
  }) {
    return span(classes: 'doc-meta-item', [
      span(classes: 'doc-meta-icon $iconClass', []),
      span(classes: 'doc-meta-copy', [
        span(classes: 'doc-meta-label', [Component.text(label)]),
        span(classes: 'doc-meta-value', [Component.text(value)]),
      ]),
    ]);
  }

  String articleClasses(Page page) {
    final bodyClass = page.data.page['bodyClass'];
    return [
      'content-article',
      if (bodyClass is String && bodyClass.isNotEmpty) bodyClass,
    ].join(' ');
  }
}
