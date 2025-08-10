class Password {
  final String email;
  final String password;
  final bool hidden;

  Password({required this.email, required this.password, required this.hidden});

  //from json
}

class PasswordList {
  final List<Password> passwordList;

  PasswordList({required this.passwordList});

  //fromJson
}
