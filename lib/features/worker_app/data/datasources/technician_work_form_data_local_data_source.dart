import 'dart:convert';
import 'dart:io';

import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_draft.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:path_provider/path_provider.dart';

typedef TechnicianWorkDraftDirectoryProvider = Future<Directory> Function();

abstract class TechnicianWorkFormDataLocalDataSource {
  Future<TechnicianWorkFormDraft?> getDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  });

  Future<TechnicianWorkFormDraft> saveDraft(TechnicianWorkFormDraft draft);

  Future<List<TechnicianWorkMediaEntity>> cacheMediaFiles({
    required int orderId,
    required TechnicianWorkFormType formType,
    required List<TechnicianWorkMediaEntity> existingMedia,
    required List<TechnicianWorkMediaSource> sourceFiles,
  });

  Future<void> deleteMediaFile(TechnicianWorkMediaEntity media);

  Future<void> clearDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  });
}

class TechnicianWorkFormDataLocalDataSourceImpl
    implements TechnicianWorkFormDataLocalDataSource {
  static const _rootFolderName = 'technician_work_form_drafts';

  final AuthLocalDataSource _authLocalDataSource;
  final TechnicianWorkDraftDirectoryProvider _directoryProvider;

  const TechnicianWorkFormDataLocalDataSourceImpl({
    required AuthLocalDataSource authLocalDataSource,
    TechnicianWorkDraftDirectoryProvider? directoryProvider,
  }) : _authLocalDataSource = authLocalDataSource,
       _directoryProvider = directoryProvider ?? _defaultDraftDirectoryProvider;

  @override
  Future<TechnicianWorkFormDraft?> getDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) async {
    final file = await _draftFile(orderId: orderId, formType: formType);
    if (!await file.exists()) return null;

    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map<String, dynamic>) return null;
      return TechnicianWorkFormDraft.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<TechnicianWorkFormDraft> saveDraft(
    TechnicianWorkFormDraft draft,
  ) async {
    final freshDraft = draft.copyWith(updatedAt: DateTime.now());
    final file = await _draftFile(
      orderId: freshDraft.orderId,
      formType: freshDraft.formType,
    );
    await file.parent.create(recursive: true);
    await file.writeAsString(jsonEncode(freshDraft.toJson()));
    return freshDraft;
  }

  @override
  Future<List<TechnicianWorkMediaEntity>> cacheMediaFiles({
    required int orderId,
    required TechnicianWorkFormType formType,
    required List<TechnicianWorkMediaEntity> existingMedia,
    required List<TechnicianWorkMediaSource> sourceFiles,
  }) async {
    if (sourceFiles.isEmpty) return existingMedia;

    final mediaDir = await _mediaDirectory(
      orderId: orderId,
      formType: formType,
    );
    await mediaDir.create(recursive: true);

    final cached = <TechnicianWorkMediaEntity>[];
    for (final source in sourceFiles) {
      final sourceFile = File(source.path);
      if (!await sourceFile.exists()) continue;

      final id = _mediaId(source.fileName);
      final extension = _extensionFor(source.fileName);
      final cachedFileName = extension.isEmpty ? id : '$id.$extension';
      final cachedPath =
          '${mediaDir.path}${Platform.pathSeparator}$cachedFileName';

      await sourceFile.copy(cachedPath);
      cached.add(
        TechnicianWorkMediaEntity(
          id: id,
          path: cachedPath,
          fileName: source.fileName.trim().isEmpty
              ? cachedFileName
              : source.fileName,
          type: source.type,
        ),
      );
    }

    return List<TechnicianWorkMediaEntity>.unmodifiable([
      ...existingMedia,
      ...cached,
    ]);
  }

  @override
  Future<void> deleteMediaFile(TechnicianWorkMediaEntity media) async {
    final file = File(media.path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  @override
  Future<void> clearDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) async {
    final draft = await _draftFile(orderId: orderId, formType: formType);
    if (await draft.exists()) {
      await draft.delete();
    }

    final mediaDir = await _mediaDirectory(
      orderId: orderId,
      formType: formType,
    );
    if (await mediaDir.exists()) {
      await mediaDir.delete(recursive: true);
    }
  }

  Future<File> _draftFile({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) async {
    final scope = await _scopeDirectory();
    return File(
      '${scope.path}${Platform.pathSeparator}${formType.storageKey}_$orderId.json',
    );
  }

  Future<Directory> _mediaDirectory({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) async {
    final scope = await _scopeDirectory();
    return Directory(
      '${scope.path}${Platform.pathSeparator}${formType.storageKey}_$orderId',
    );
  }

  Future<Directory> _scopeDirectory() async {
    final root = await _directoryProvider();
    final scope = _scopeKey();
    return Directory('${root.path}${Platform.pathSeparator}$scope');
  }

  String _scopeKey() {
    final token = _authLocalDataSource.getToken()?.trim();
    final raw = token == null || token.isEmpty ? 'guest' : token;
    if (raw == 'guest') return raw;

    return 'user_${_stableShortHash(raw)}';
  }

  String _stableShortHash(String value) {
    var hash = BigInt.parse('14695981039346656037');
    final prime = BigInt.from(1099511628211);
    final mask = (BigInt.one << 64) - BigInt.one;

    for (final byte in utf8.encode(value)) {
      hash = (hash ^ BigInt.from(byte)) * prime & mask;
    }
    return hash.toRadixString(16).padLeft(16, '0');
  }

  String _mediaId(String fileName) {
    final normalized = fileName
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
    final suffix = DateTime.now().microsecondsSinceEpoch.toString();
    return normalized.isEmpty ? suffix : '${normalized}_$suffix';
  }

  String _extensionFor(String fileName) {
    final parts = fileName.split('.');
    if (parts.length < 2) return '';
    return parts.last.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }
}

Future<Directory> _defaultDraftDirectoryProvider() async {
  final documents = await getApplicationDocumentsDirectory();
  return Directory(
    '${documents.path}${Platform.pathSeparator}${TechnicianWorkFormDataLocalDataSourceImpl._rootFolderName}',
  );
}
