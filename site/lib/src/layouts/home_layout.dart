import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_content/jaspr_content.dart';

import '../util.dart';

class HomeLayout extends PageLayoutBase {
  const HomeLayout();

  @override
  Pattern get name => 'home';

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
      const Document.body(attributes: {'class': 'home-site'}),
      a(
        id: 'skip-to-content',
        href: '#main-content',
        [Component.text('Skip to content')],
      ),
      header(classes: 'home-header', [
        a(classes: 'home-brand', href: withBasePath('/'), [
          span(classes: 'home-brand-mark', [Component.text('AGL')]),
          span([Component.text('Bluetooth Integration')]),
        ]),
        nav(classes: 'home-nav', [
          a(href: withBasePath('/project/'), [Component.text('Docs')]),
          a(href: withBasePath('/bluez/'), [Component.text('BlueZ guide')]),
          a(href: withBasePath('/journal/'), [Component.text('Journey')]),
          a(href: withBasePath('/search/'), [Component.text('Search')]),
        ]),
      ]),
      main_(id: 'main-content', classes: 'home-main', [
        article(classes: 'home-content', [child]),
      ]),
      const footer(classes: 'home-footer', [
        Component.text('Jaydon GSoC 2026 - Automotive Grade Linux Bluetooth'),
      ]),
    ]);
  }
}
