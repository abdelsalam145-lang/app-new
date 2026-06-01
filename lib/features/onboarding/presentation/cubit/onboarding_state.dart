abstract class OnboardingState {
  const OnboardingState();
}

class OnboardingInitial extends OnboardingState {
  final int currentPage;
  const OnboardingInitial({this.currentPage = 0});
}

class OnboardingPageChanged extends OnboardingState {
  final int currentPage;
  const OnboardingPageChanged(this.currentPage);
}

class OnboardingCompleted extends OnboardingState {
  const OnboardingCompleted();
}
