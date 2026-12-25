import 'package:dlna_dart/dlna.dart';

/// Treat legacy Lebo control URLs as relative paths, not URI schemes.
void normalizeLegacyDlnaControlUrls(DLNADevice device) {
  for (final service in device.info.serviceList) {
    final path = service['controlURL'];
    if (path is String && path.startsWith('_urn:schemas-upnp-org:service:')) {
      // dlna_dart 0.1.4 already resolves `_urn:` as a path. A `./` prefix
      // is treated as a normal relative URL and keeps the extra `./`.
      service['controlURL'] = '/$path';
    }
  }
}
