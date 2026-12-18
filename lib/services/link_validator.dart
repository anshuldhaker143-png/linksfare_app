class LinkValidationResult {
  final bool isValid;
  final Uri? uri;
  final String? error;

  const LinkValidationResult._(this.isValid, this.uri, this.error);

  factory LinkValidationResult.valid(Uri uri) =>
      LinkValidationResult._(true, uri, null);

  factory LinkValidationResult.invalid(String error) =>
      LinkValidationResult._(false, null, error);
}

class LinkValidator {
  static LinkValidationResult validate(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return LinkValidationResult.invalid('Please enter a valid link.');
    }
    if (trimmed.contains('\n') || trimmed.contains('\r')) {
      return LinkValidationResult.invalid('Enter only one link at a time.');
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return LinkValidationResult.invalid('Invalid URL format.');
    }

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      return LinkValidationResult.invalid('Only HTTP and HTTPS links are allowed.');
    }

    return LinkValidationResult.valid(uri);
  }

  static bool isLinksfareShortUrl(Uri uri) {
    final host = uri.host.toLowerCase();
    return (host == 'linksfare.app' || host == 'www.linksfare.app') &&
        uri.path.startsWith('/l/');
  }
}
