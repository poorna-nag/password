import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:statemangement/features/auth/models/user_model.dart';

import 'package:statemangement/features/auth/repo/api_repo.dart';

class ApiRepoImpl extends ApiRepo {
  @override
  Future<UserModel> fetchData() async {
    final url = Uri.parse('https://api.mocklets.com/p1130/login');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return UserModel.fromJson(data);
    } else {
      throw Exception('Error in Bloc page');
    }
  }
}

//apiendpoint: https://api.mocklets.com/p1130/login
