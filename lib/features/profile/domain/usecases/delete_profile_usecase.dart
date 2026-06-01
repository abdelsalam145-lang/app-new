import 'package:asemaa_elkoon/features/profile/domain/repositories/profile_repository.dart';

class DeleteProfileUseCase {
  final ProfileRepository repository;

  DeleteProfileUseCase(this.repository);

  Future<void> call() async => repository.deleteProfile();
}
