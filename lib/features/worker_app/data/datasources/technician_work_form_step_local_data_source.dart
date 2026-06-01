import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class TechnicianWorkFormStepLocalDataSource {
  int? getStep({
    required int orderId,
    required TechnicianWorkFormType formType,
  });

  Future<void> saveStep({
    required int orderId,
    required TechnicianWorkFormType formType,
    required int stepIndex,
  });

  Future<void> clearStep({
    required int orderId,
    required TechnicianWorkFormType formType,
  });
}

class TechnicianWorkFormStepLocalDataSourceImpl
    implements TechnicianWorkFormStepLocalDataSource {
  static const _keyPrefix = 'technician_work_form_step';

  final SharedPreferences _prefs;
  final AuthLocalDataSource _authLocalDataSource;

  const TechnicianWorkFormStepLocalDataSourceImpl({
    required SharedPreferences prefs,
    required AuthLocalDataSource authLocalDataSource,
  }) : _prefs = prefs,
       _authLocalDataSource = authLocalDataSource;

  @override
  int? getStep({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) {
    return _prefs.getInt(_keyFor(orderId: orderId, formType: formType));
  }

  @override
  Future<void> saveStep({
    required int orderId,
    required TechnicianWorkFormType formType,
    required int stepIndex,
  }) {
    return _prefs.setInt(
      _keyFor(orderId: orderId, formType: formType),
      stepIndex,
    );
  }

  @override
  Future<void> clearStep({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) {
    return _prefs.remove(_keyFor(orderId: orderId, formType: formType));
  }

  String _keyFor({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) {
    final token = _authLocalDataSource.getToken()?.trim();
    final scope = (token == null || token.isEmpty) ? 'guest' : token;
    return '$_keyPrefix::$scope::${formType.storageKey}::$orderId';
  }
}
