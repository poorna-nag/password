abstract class LoginState {}

class LoginLoading extends LoginState {}

class LoadinginitState extends LoginState {}

class LoginSuccess extends LoginState {
  final String name;
  final int age;

  LoginSuccess({required this.name, required this.age});
}
