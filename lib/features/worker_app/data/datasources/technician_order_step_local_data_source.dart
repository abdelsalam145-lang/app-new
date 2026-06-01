import 'dart:convert';

import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class TechnicianOrderStepLocalDataSource {
  Future<void> saveStep({
    required int orderId,
    required TechnicianOrderStatus status,
  });

  TechnicianOrderStatus? getStep(int orderId);
}

class TechnicianOrderStepLocalDataSourceImpl
    implements TechnicianOrderStepLocalDataSource {
  static const _keyPrefix = 'technician_order_step';
  @visibleForTesting
  static const cacheLifetime = Duration(seconds: 15);

  final SharedPreferences _prefs;
  final AuthLocalDataSource _authLocalDataSource;
  final DateTime Function() _now;

  const TechnicianOrderStepLocalDataSourceImpl({
    required SharedPreferences prefs,
    required AuthLocalDataSource authLocalDataSource,
    DateTime Function()? now,
  }) : _prefs = prefs,
       _authLocalDataSource = authLocalDataSource,
       _now = now ?? DateTime.now;

  @override
  TechnicianOrderStatus? getStep(int orderId) {
    final rawValue = _prefs.getString(_keyFor(orderId));
    if (rawValue == null || rawValue.trim().isEmpty) return null;

    final cachedStep = _decodeCacheEntry(rawValue);
    if (cachedStep == null) {
      // Ignore legacy raw-string cache entries so old stale terminal states
      // cannot override fresh backend statuses after app upgrade.
      return null;
    }

    if (_now().millisecondsSinceEpoch - cachedStep.savedAtMs >
        cacheLifetime.inMilliseconds) {
      return null;
    }

    return cachedStep.status;
  }

  @override
  Future<void> saveStep({
    required int orderId,
    required TechnicianOrderStatus status,
  }) {
    return _prefs.setString(
      _keyFor(orderId),
      jsonEncode({
        'status': status.toApiValue(),
        'saved_at_ms': _now().millisecondsSinceEpoch,
      }),
    );
  }

  _CachedTechnicianOrderStep? _decodeCacheEntry(String rawValue) {
    try {
      final decoded = jsonDecode(rawValue);
      if (decoded is! Map) return null;

      final status = technicianOrderStatusFromApiValue(
        decoded['status']?.toString(),
      );
      final savedAtMs = decoded['saved_at_ms'];
      final parsedSavedAtMs = switch (savedAtMs) {
        int value => value,
        num value => value.toInt(),
        String value => int.tryParse(value),
        _ => null,
      };

      if (status == null || parsedSavedAtMs == null) return null;
      return _CachedTechnicianOrderStep(status, parsedSavedAtMs);
    } catch (_) {
      return null;
    }
  }

  String _keyFor(int orderId) {
    final token = _authLocalDataSource.getToken()?.trim();
    final scope = (token == null || token.isEmpty) ? 'guest' : token;
    return '$_keyPrefix::$scope::$orderId';
  }
}

class _CachedTechnicianOrderStep {
  final TechnicianOrderStatus status;
  final int savedAtMs;

  const _CachedTechnicianOrderStep(this.status, this.savedAtMs);
}
