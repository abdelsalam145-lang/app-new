import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';

String resolveBackendImageUrl(String? rawUrl) {
  final raw =
      rawUrl
          ?.trim()
          .replaceAll('\\', '/')
          .replaceAll('"', '')
          .replaceAll("'", '') ??
      '';
  if (raw.isEmpty) return '';

  final parsed = Uri.tryParse(raw);
  if (parsed != null && parsed.hasScheme) return raw;

  final apiBase = Uri.parse(ApiEndpoints.baseUrl);
  final origin = Uri(
    scheme: apiBase.scheme,
    host: apiBase.host,
    port: apiBase.hasPort ? apiBase.port : null,
  );

  if (raw.startsWith('//')) {
    return '${apiBase.scheme}:$raw';
  }

  if (raw.startsWith('/')) {
    return origin.resolve(raw).toString();
  }

  return origin.resolve('/$raw').toString();
}
