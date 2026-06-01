import 'package:asemaa_elkoon/features/settings/domain/entities/support_info.dart';
import 'package:asemaa_elkoon/features/settings/domain/repositories/settings_repository.dart';

class GetSupportUseCase {
  final SettingsRepository _repository;
  const GetSupportUseCase(this._repository);

  Future<SupportInfo> call() => _repository.getSupport();
}
