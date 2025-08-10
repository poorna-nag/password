import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statemangement/features/auth/presentetion/bloc/loginState.dart';
import 'package:statemangement/features/auth/presentetion/bloc/loginevent.dart';
import 'package:statemangement/features/auth/repo/api_repo.dart';
import 'package:statemangement/features/auth/repo/api_repo_impl.dart';
import 'package:statemangement/features/auth/repo/auth_repo.dart';
import 'package:statemangement/features/auth/repo/auth_repo_impl.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  AuthRepo repo = AuthRepoImpl();
  ApiRepo apiRepo = ApiRepoImpl();
  LoginBloc() : super(LoadinginitState()) {
    on<LoginPressed>((event, emit) async {
      emit(LoginLoading());
      // final data = await repo.login(event.email, event.password);
      // await Future.delayed(Duration(seconds: 3));
      final apidata = await apiRepo.fetchData(); //apiData shoule be of type UserModel
      emit(LoginSuccess(name: apidata.name, age: apidata.age));
    });
  }
}
