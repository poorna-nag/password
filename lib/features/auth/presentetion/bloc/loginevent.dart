abstract class LoginEvent {}

class LoginPressed extends LoginEvent {
  final String email;
  final String password;

  LoginPressed(this.email, this.password);
}

class ApiSeviceEvent extends LoginEvent {}

class FetchDataEvent extends LoginEvent {
  final String fetchDataUrl;

  FetchDataEvent(this.fetchDataUrl);
}
