import 'package:statemangement/features/auth/models/user_model.dart';

abstract class ApiRepo {
  Future<UserModel> fetchData();
}
