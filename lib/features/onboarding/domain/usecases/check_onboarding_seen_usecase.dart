import '../repositories/onboarding_repository.dart';

class CheckOnboardingSeenUseCase {
  final OnboardingRepository repository;

  CheckOnboardingSeenUseCase(this.repository);

  bool call() => repository.hasSeenOnboarding();
}
