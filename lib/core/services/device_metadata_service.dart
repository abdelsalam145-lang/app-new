import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceMetadata {
  final String id;
  final String type;
  final String fcmToken;

  const DeviceMetadata({
    required this.id,
    required this.type,
    required this.fcmToken,
  });
}

abstract class DeviceMetadataService {
  Future<DeviceMetadata> getMetadata();
}

class DeviceMetadataServiceImpl implements DeviceMetadataService {
  static const _deviceIdKey = 'app_unique_device_id';
  // Maximum time to wait for the APNs token on iOS before giving up.
  static const _apnsWaitTimeout = Duration(seconds: 8);
  static const _apnsPollInterval = Duration(milliseconds: 500);

  final FlutterSecureStorage _secureStorage;

  DeviceMetadataServiceImpl({FlutterSecureStorage? secureStorage})
    : _secureStorage =
          secureStorage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
          );

  @override
  Future<DeviceMetadata> getMetadata() async {
    return DeviceMetadata(
      id: await _stableDeviceId(),
      type: _deviceType,
      fcmToken: await _validFcmToken(),
    );
  }

  // Returns a stable UUID persisted in secure storage. Generated once on first
  // launch; survives app updates but is reset on full uninstall (intentional).
  Future<String> _stableDeviceId() async {
    try {
      final stored = await _secureStorage.read(key: _deviceIdKey);
      if (stored != null && stored.trim().isNotEmpty) return stored.trim();
      final fresh = const Uuid().v4();
      await _secureStorage.write(key: _deviceIdKey, value: fresh);
      return fresh;
    } catch (_) {
      // Secure storage unavailable (emulator, root). Fall back to a session-
      // scoped UUID so we don't crash, but this ID won't survive restarts.
      return const Uuid().v4();
    }
  }

  // On iOS: wait for APNs handshake before calling getToken(), because Firebase
  // returns a garbage token when APNs has not yet registered with Apple.
  // On Android: call getToken() directly — no APNs involved.
  Future<String> _validFcmToken() async {
    try {
      if (Platform.isIOS) {
        await _waitForApnsToken();
      }
      final token = await FirebaseMessaging.instance.getToken();
      return token?.trim() ?? '';
    } catch (_) {
      return '';
    }
  }

  Future<void> _waitForApnsToken() async {
    final deadline = DateTime.now().add(_apnsWaitTimeout);
    while (DateTime.now().isBefore(deadline)) {
      final apns = await FirebaseMessaging.instance.getAPNSToken();
      if (apns != null) return;
      await Future<void>.delayed(_apnsPollInterval);
    }
    // Timed out — getToken() may still succeed if APNs registers late.
  }

  String get _deviceType {
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    return Platform.operatingSystem;
  }
}

// Call this once after Firebase.initializeApp() (e.g. in bootstrap.dart) to
// keep the backend's FCM token in sync when Firebase rotates it.
void listenForFcmTokenRefresh(void Function(String newToken) onRefresh) {
  FirebaseMessaging.instance.onTokenRefresh.listen(onRefresh);
}
