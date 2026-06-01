import 'package:asemaa_elkoon/core/services/places/places_locale_context.dart';
import 'package:geocoding/geocoding.dart' as geocoding;

class PlacesAddressFormatter {
  static const String _arabicComma = '\u060C';
  static const String _saudiCountryEnglish = 'saudi arabia';
  static const String _saudiCountryArabic =
      '\u0627\u0644\u0645\u0645\u0644\u0643\u0629 \u0627\u0644\u0639\u0631\u0628\u064A\u0629 \u0627\u0644\u0633\u0639\u0648\u062F\u064A\u0629';
  static const List<String> _redundantAreaWords = [
    'province',
    'region',
    'state',
    'governorate',
    'county',
    'district',
    '\u0645\u0646\u0637\u0642\u0629',
    '\u0645\u062D\u0627\u0641\u0638\u0629',
    '\u0648\u0644\u0627\u064A\u0629',
    '\u0625\u0642\u0644\u064A\u0645',
  ];
  static const List<String> _unnamedRoadTerms = [
    'unnamed road',
    '\u0637\u0631\u064A\u0642 \u063A\u064A\u0631 \u0645\u0633\u0645\u0649',
  ];

  const PlacesAddressFormatter(this._localeContext);

  final PlacesLocaleContext _localeContext;

  String cleanGoogleFormattedAddress(String value) {
    final rawParts = value.replaceAll(_arabicComma, ',').split(',');
    final locality = rawParts.length > 2 ? rawParts[rawParts.length - 2] : null;
    final country = rawParts.isNotEmpty ? rawParts.last : null;
    final cleanedParts = _compactAddressParts([
      ...rawParts.take(
        rawParts.length > 1 ? rawParts.length - 2 : rawParts.length,
      ),
      locality,
      country,
    ]);
    return cleanedParts.join(', ');
  }

  String formatGoogleGeocodeResult(Map<String, dynamic> result) {
    final rawComponents = result['address_components'] as List<dynamic>? ?? [];
    final components = rawComponents
        .whereType<Map>()
        .map((component) => Map<String, dynamic>.from(component))
        .toList();

    final pointOfInterest = _addressComponent(components, const [
      'premise',
      'point_of_interest',
      'establishment',
      'subpremise',
    ]);
    final route = _addressComponent(components, const ['route']);
    final district = _addressComponent(components, const [
      'sublocality_level_1',
      'sublocality',
      'neighborhood',
    ]);
    final locality = _addressComponent(components, const [
      'locality',
      'administrative_area_level_2',
    ]);
    final administrativeArea = _addressComponent(components, const [
      'administrative_area_level_1',
    ]);
    final country = _addressComponent(components, const ['country']);

    final primaryLine = _preferredLocalizedPart([pointOfInterest, route]);
    final localityLine = _preferredLocalizedPart([locality, district]);
    final areaLine = localityLine.isEmpty
        ? _preferredLocalizedPart([administrativeArea])
        : '';
    final parts = _compactAddressParts([
      primaryLine,
      district,
      localityLine,
      areaLine,
      country,
    ]);

    if (parts.isNotEmpty) return parts.join(', ');
    return cleanGoogleFormattedAddress(
      result['formatted_address'] as String? ?? '',
    );
  }

  String formatPlacemark(geocoding.Placemark placemark) {
    final locality = placemark.locality?.trim() ?? '';
    final administrativeArea = placemark.administrativeArea?.trim() ?? '';
    final primaryLine = _preferredLocalizedPart([
      placemark.name,
      placemark.thoroughfare,
      _firstAddressSegment(placemark.street),
    ]);
    final district = _preferredLocalizedPart([
      placemark.subLocality,
      placemark.subAdministrativeArea,
    ]);
    final localityLine = _preferredLocalizedPart([locality]);
    final areaLine = localityLine.isEmpty
        ? _preferredLocalizedPart([administrativeArea])
        : '';

    final parts = _compactAddressParts([
      primaryLine,
      district,
      localityLine,
      areaLine,
      placemark.country,
    ]);

    return parts.join(', ');
  }

  String _addressComponent(
    List<Map<String, dynamic>> components,
    List<String> candidateTypes,
  ) {
    for (final type in candidateTypes) {
      for (final component in components) {
        final types = component['types'] as List<dynamic>? ?? const [];
        if (!types.contains(type)) continue;
        return component['long_name'] as String? ?? '';
      }
    }
    return '';
  }

  List<String> _compactAddressParts(Iterable<String?> rawParts) {
    final cleanedParts = _uniqueAddressParts(rawParts);
    if (cleanedParts.isEmpty) return const [];

    final trimmed = List<String>.from(cleanedParts);
    if (trimmed.length > 1 && _isSaudiCountry(trimmed.last)) {
      trimmed.removeLast();
    }

    if (trimmed.length >= 4) {
      return trimmed.take(4).toList();
    }
    return trimmed;
  }

  String _preferredLocalizedPart(Iterable<String?> rawParts) {
    final cleanedParts = _uniqueAddressParts(rawParts);
    if (cleanedParts.isEmpty) return '';
    if (cleanedParts.length == 1) return cleanedParts.first;

    final prefersArabic = _localeContext.languageCode.toLowerCase().startsWith(
      'ar',
    );
    final preferredScriptMatch = cleanedParts.firstWhere(
      (part) => prefersArabic ? _containsArabic(part) : _containsLatin(part),
      orElse: () => '',
    );
    if (preferredScriptMatch.isNotEmpty) return preferredScriptMatch;

    return cleanedParts.first;
  }

  List<String> _uniqueAddressParts(Iterable<String?> rawParts) {
    final unique = <String>[];
    final seen = <String>{};

    for (final rawPart in rawParts) {
      final part = rawPart?.trim() ?? '';
      if (part.isEmpty) continue;

      final segments = part.replaceAll(_arabicComma, ',').split(',');
      for (final rawSegment in segments) {
        final cleanedSegment = _cleanAddressSegment(rawSegment);
        if (cleanedSegment.isEmpty) continue;

        final key = _comparisonKey(cleanedSegment);
        if (key.isEmpty || seen.contains(key)) continue;

        seen.add(key);
        unique.add(cleanedSegment);
      }
    }

    return unique;
  }

  String _cleanAddressSegment(String value) {
    var cleaned = value.trim();
    if (cleaned.isEmpty) return '';

    cleaned = cleaned.replaceAll(
      RegExp(r'\b[A-Z]{2,}\d{3,}[A-Z\d]*\b', caseSensitive: false),
      '',
    );
    cleaned = cleaned.replaceAll(RegExp(r'\b\d{5}(?:\s+\d{4})?\b'), '');
    cleaned = cleaned.replaceAll(
      RegExp(r'\b[A-Z0-9]{2,}\+[A-Z0-9]{2,}\b', caseSensitive: false),
      '',
    );
    cleaned = cleaned.replaceAll(RegExp(r'^\d+\s+'), '');
    cleaned = cleaned.replaceAll(RegExp(r'\s{2,}'), ' ');
    cleaned = cleaned.replaceAll(
      RegExp('^[\\s,$_arabicComma-]+|[\\s,$_arabicComma-]+\$'),
      '',
    );
    cleaned = _stripAreaDescriptor(cleaned);

    if (cleaned.isEmpty) return '';
    if (_isUnnamedRoad(cleaned)) return '';
    if (_looksLikeMapCode(cleaned)) return '';
    if (RegExp(r'^\d+$').hasMatch(cleaned)) return '';
    return cleaned;
  }

  String _comparisonKey(String value) {
    return value.trim().toLowerCase().replaceAll(
      RegExp(r'[^a-z0-9\u0600-\u06FF]+'),
      '',
    );
  }

  bool _looksLikeMapCode(String value) {
    final normalized = value.replaceAll(
      RegExp('[\\s,$_arabicComma\\-\\+]+'),
      '',
    );
    return RegExp(
      r'^[a-z]{2,}\d{3,}[a-z\d]*$',
      caseSensitive: false,
    ).hasMatch(normalized);
  }

  String? _firstAddressSegment(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;

    final segments = trimmed.replaceAll(_arabicComma, ',').split(',');
    for (final rawSegment in segments) {
      final cleanedSegment = _cleanAddressSegment(rawSegment);
      if (cleanedSegment.isNotEmpty) return cleanedSegment;
    }
    return null;
  }

  String _stripAreaDescriptor(String value) {
    var cleaned = value.trim();
    for (final word in _redundantAreaWords) {
      cleaned = cleaned.replaceAll(
        RegExp('\\b${RegExp.escape(word)}\\b', caseSensitive: false),
        '',
      );
    }
    cleaned = cleaned.replaceAll(RegExp(r'\s{2,}'), ' ');
    cleaned = cleaned.replaceAll(
      RegExp('^[\\s,$_arabicComma-]+|[\\s,$_arabicComma-]+\$'),
      '',
    );
    return cleaned.trim();
  }

  bool _isUnnamedRoad(String value) {
    final normalized = _comparisonKey(value);
    for (final term in _unnamedRoadTerms) {
      if (normalized == _comparisonKey(term)) return true;
    }
    return false;
  }

  bool _isSaudiCountry(String value) {
    final normalized = value.trim().toLowerCase();
    return normalized == _saudiCountryEnglish ||
        value.trim() == _saudiCountryArabic;
  }

  bool _containsArabic(String value) =>
      RegExp(r'[\u0600-\u06FF]').hasMatch(value);

  bool _containsLatin(String value) => RegExp(r'[A-Za-z]').hasMatch(value);
}
