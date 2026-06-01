import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('appRemoteImageIsSvg', () {
    test('recognizes svg urls with query params', () {
      expect(
        appRemoteImageIsSvg('https://example.com/assets/icon.svg?token=123'),
        isTrue,
      );
    });

    test('does not flag raster urls as svg', () {
      expect(
        appRemoteImageIsSvg('https://example.com/assets/icon.png?version=2'),
        isFalse,
      );
    });
  });

  group('appNetworkImageProvider', () {
    test('returns a provider for raster images', () {
      final provider = appNetworkImageProvider(
        'https://example.com/assets/icon.jpg',
      );

      expect(provider, isNotNull);
    });

    test('returns null for svg images', () {
      final provider = appNetworkImageProvider(
        'https://example.com/assets/icon.svg',
      );

      expect(provider, isNull);
    });
  });
}
