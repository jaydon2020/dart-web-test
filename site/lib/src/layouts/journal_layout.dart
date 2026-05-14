import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_content/jaspr_content.dart';

import '../util.dart';
import 'journey_layout.dart';

class JournalLayout extends JourneyLayout {
  const JournalLayout();

  @override
  Pattern get name => 'journal';

  @override
  Component buildPageHeader(Page page) {
    final description = pageDescription(page);
    final week = page.data.page['week'];
    final publishDate = page.data.page['publishDate'];
    final status = page.data.page['status'];
    final readingTime = page.data.page['readingTime'];

    return header(classes: 'page-header journal-header', [
      div(classes: 'section-label', [
        Component.text(week is String ? 'Week $week' : 'Weekly Log'),
      ]),
      h1([Component.text(pageTitle(page))]),
      if (description.isNotEmpty) p([Component.text(description)]),
      div(classes: 'journal-meta', [
        if (publishDate is String && publishDate.isNotEmpty)
          span([Component.text(displayDate(publishDate))]),
        if (status is String && status.isNotEmpty)
          span([Component.text(status)]),
        if (readingTime is String && readingTime.isNotEmpty)
          span([Component.text(readingTime)]),
      ]),
    ]);
  }

  @override
  String articleClasses(Page page) => '${super.articleClasses(page)} journal';
}
