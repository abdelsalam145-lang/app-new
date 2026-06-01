import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/complete_onboarding_usecase.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final CompleteOnboardingUseCase completeOnboardingUseCase;

  static const int pageCount = 3;

  OnboardingCubit({required this.completeOnboardingUseCase})
    : super(const OnboardingInitial());

  int get currentPage => switch (state) {
    OnboardingPageChanged s => s.currentPage,
    _ => 0,
  };

  void onPageChanged(int page) => emit(OnboardingPageChanged(page));

  Future<void> finish() async {
    await completeOnboardingUseCase();
    emit(const OnboardingCompleted());
  }
}
