import 'dart:convert';

import 'package:asemaa_elkoon/features/order_details/data/models/order_details_value_parser.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_media_entity.dart';

final class OrderMediaListParser {
  const OrderMediaListParser._();

  static List<OrderMediaEntity> parse(dynamic value, {dynamic fallbackValue}) {
    final media = _extract(value);
    if (media.isNotEmpty) return media;
    return _extract(fallbackValue);
  }

  static List<OrderMediaEntity> _extract(dynamic value) {
    if (value is Iterable) {
      final mediaByUrl = <String, OrderMediaEntity>{};
      for (final item in value.expand(_extract)) {
        mediaByUrl.putIfAbsent(item.url, () => item);
      }
      return mediaByUrl.values.toList(growable: false);
    }

    if (value is Map) {
      final media = OrderDetailsValueParser.asMap(value);
      final mediaType = OrderDetailsValueParser.nullableText(
        media['media_type'],
      );

      for (final key in const [
        'url',
        'image',
        'path',
        'file',
        'media',
        'original_url',
        'download_url',
      ]) {
        final text = OrderDetailsValueParser.nullableText(media[key]);
        if (text != null) {
          return [OrderMediaEntity.fromUrl(text, mediaType: mediaType)];
        }
      }

      return const [];
    }

    final singleValue = OrderDetailsValueParser.nullableText(value);
    if (singleValue == null) return const [];

    if ((singleValue.startsWith('[') && singleValue.endsWith(']')) ||
        (singleValue.startsWith('{') && singleValue.endsWith('}'))) {
      try {
        return _extract(jsonDecode(singleValue));
      } catch (_) {}
    }

    return singleValue
        .replaceAll('\r\n', '\n')
        .split('\n')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .map((item) => OrderMediaEntity.fromUrl(item))
        .toList(growable: false);
  }
}
