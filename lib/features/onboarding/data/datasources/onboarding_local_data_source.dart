import 'package:shared_preferences/shared_preferences.dart';

abstract class OnboardingLocalDataSource {
  bool hasSeenOnboarding();
  Future<void> setOnboardingSeen();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  static const String _onboardingKey = 'onboarding_seen';

  final SharedPreferences sharedPreferences;

  OnboardingLocalDataSourceImpl({required this.sharedPreferences});

  @override
  bool hasSeenOnboarding() =>
      sharedPreferences.getBool(_onboardingKey) ?? false;

  @override
  Future<void> setOnboardingSeen() =>
      sharedPreferences.setBool(_onboardingKey, true);
}
