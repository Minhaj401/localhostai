class ModelDownloadInfo {
  const ModelDownloadInfo({
    this.source = '',
    this.license = '',
    this.note = '',
    this.sourceUri,
    this.licenseUri,
  });

  final String source;
  final String license;
  final String note;
  final Uri? sourceUri;
  final Uri? licenseUri;

  String get licenseLabel => licenseUri == null ||
          const ['', 'other', 'unknown'].contains(license.toLowerCase())
      ? 'License unknown'
      : 'License: $license';

  factory ModelDownloadInfo.fromJson(Map<String, dynamic> json,
          {String fallbackSource = ''}) =>
      ModelDownloadInfo(
        source: json['source_label'] as String? ?? fallbackSource,
        license: (json['license'] as String? ?? '').trim(),
        note: json['license_note'] as String? ?? '',
        sourceUri: _webUri(json['source_url']),
        licenseUri: _webUri(json['license_url']),
      );

  static Uri? _webUri(Object? raw) {
    final uri = raw is String ? Uri.tryParse(raw) : null;
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery) {
      return null;
    }
    return uri;
  }
}
