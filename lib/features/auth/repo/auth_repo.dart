import 'package:statemangement/features/auth/models/user_model.dart';

abstract class AuthRepo {
  Future<UserModel> login(String email, String password);
}
