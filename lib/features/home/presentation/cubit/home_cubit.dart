import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomeDataUseCase _getHomeData;
  final GetProfileUseCase _getProfile;

  HomeCubit({
    required GetHomeDataUseCase getHomeData,
    required GetProfileUseCase getProfile,
  }) : _getHomeData = getHomeData,
       _getProfile = getProfile,
       super(const HomeInitial());

  Future<void> loadHomeData() async {
    if (isClosed) return;
    emit(const HomeLoading());
    try {
      final homeData = await _getHomeData();
      if (isClosed) return;
      emit(HomeLoaded(homeData: homeData));
      // Profile is non-blocking — home renders even if this fails.
      try {
        final profile = await _getProfile();
        if (isClosed) return;
        emit(HomeLoaded(homeData: homeData, profile: profile));
      } catch (_) {}
    } on AppException catch (e) {
      if (isClosed) return;
      emit(HomeError(message: e.message));
    } catch (_) {
      if (isClosed) return;
      emit(
        HomeError(
          message: AppErrorMessages.resolve(AppErrorMessageKey.homeLoad),
        ),
      );
    }
  }
}
