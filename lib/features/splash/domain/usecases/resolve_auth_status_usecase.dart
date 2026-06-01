import 'package:asemaa_elkoon/features/splash/domain/datasources/splash_local_data_source.dart';
import 'package:asemaa_elkoon/features/splash/domain/entities/splash_auth_result.dart';

final class ResolveAuthStatusUseCase {
  final SplashLocalDataSource _dataSource;

  const ResolveAuthStatusUseCase(this._dataSource);

  Future<SplashAuthResult> call() => _dataSource.resolveAuthStatus();
}
