import 'package:statemangement/features/auth/models/user_model.dart';
import 'package:statemangement/features/auth/repo/auth_repo.dart';

class AuthRepoImpl extends AuthRepo {
  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 3));
    return UserModel(name: "adi", age: 25);
  }
}
 
