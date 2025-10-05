import '../../domain/usecase/update_user_profile_usecase.dart';

abstract class BaseProfileDataSource {
  Future getUserProfile(String id);
  Future updateUserProfile(UpdateProfileParams params);
  Future logout();
}
