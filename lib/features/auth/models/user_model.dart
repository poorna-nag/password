class UserModel {
  final String name;
  final int age;

  UserModel({required this.name, required this.age});

  // static UserModel getModelFromJson(Map<String, dynamic> json) {
  //   return UserModel(name: json['name'], age: json['age']);
  // }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(name: json['name'], age: json['age']);
  }

  // factory UserModel.toJson(Map<String, dynamic> json) {
  //   return UserModel(name: json['name'], age: json['age']);
  // }
}
