import 'package:jaspr_content/jaspr_content.dart';
import 'package:path/path.dart' as path;

const rawBasePath = String.fromEnvironment('BASE_PATH', defaultValue: '/');
const siteUrl = String.fromEnvironment('SITE_URL', defaultValue: '');
const productionBuild = bool.fromEnvironment('PRODUCTION');

final siteSrcDirectoryPath = path.join('..', 'src');

String get normalizedBasePath => _normalizeBasePath(rawBasePath);

String withBasePath(String value) {
  if (value.isEmpty ||
      value.startsWith('#') ||
      value.startsWith('http://') ||
      value.startsWith('https://') ||
      value.startsWith('mailto:') ||
      value.startsWith('tel:') ||
      value.startsWith('data:') ||
      value.startsWith('//')) {
    return value;
  }

  final base = normalizedBasePath;
  if (base == '/') {
    return value.startsWith('/') ? value : '/$value';
  }

  final strippedValue = value.startsWith('/') ? value.substring(1) : value;
  return '$base$strippedValue';
}

String clientIdWithBasePath(String value) {
  final strippedValue = value.startsWith('/') ? value.substring(1) : value;
  final base = normalizedBasePath;
  if (base == '/') return strippedValue;
  return '${base.substring(1)}$strippedValue';
}

String pageTitle(Page page) {
  final title = page.data.page['title'];
  return title is String && title.isNotEmpty ? title : 'Untitled';
}

String pageDescription(Page page) {
  final description = page.data.page['description'];
  return description is String ? description : '';
}

String pageSection(Page page) {
  final section = page.data.page['section'];
  if (section is String && section.isNotEmpty) return section;

  if (page.url.startsWith('/journal')) return 'Weekly Logs';
  if (page.url.startsWith('/project')) return 'Proposal';
  if (page.url.startsWith('/reports')) return 'Reports';
  if (page.url.startsWith('/resources')) return 'Resources';
  return 'Overview';
}

bool sameUrl(String currentUrl, String targetUrl) =>
    _stripTrailingSlash(_withoutFragment(currentUrl)) ==
    _stripTrailingSlash(_withoutFragment(targetUrl));

String displayDate(String? value) {
  if (value == null || value.isEmpty) return '';
  final parsed = DateTime.tryParse(value);
  if (parsed == null) return value;
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[parsed.month - 1]} ${parsed.day}, ${parsed.year}';
}

String _normalizeBasePath(String value) {
  var normalized = value.trim();
  if (normalized.isEmpty) return '/';
  if (!normalized.startsWith('/')) normalized = '/$normalized';
  if (!normalized.endsWith('/')) normalized = '$normalized/';
  return normalized;
}

String _stripTrailingSlash(String value) {
  if (value.length <= 1) return value;
  return value.endsWith('/') ? value.substring(0, value.length - 1) : value;
}

String _withoutFragment(String value) => value.split('#').first;
