// lib/features/book_reader/data/sphinx_asset_resolver.dart
class SphinxAssetResolver {
  final String htmlRootAssetPath;

  const SphinxAssetResolver({
    this.htmlRootAssetPath = 'docs/sphinx/_build/html',
  });

  String resolveAssetPath(String relativeOrPagePath) {
    final withoutFragment = relativeOrPagePath
        .split('#')
        .first
        .split('?')
        .first;
    final clean = withoutFragment.replaceFirst(RegExp(r'^/+'), '');
    if (clean.isEmpty) {
      return '$htmlRootAssetPath/index.html';
    }
    return '$htmlRootAssetPath/$clean';
  }

  bool isExternalUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    return uri.scheme == 'http' || uri.scheme == 'https';
  }
}
