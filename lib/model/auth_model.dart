class AuthModel {
  String? name;
  String? number;
  String? email;
  String? password;
  String? corfirmPassword;
  String? uid;
  String? location;

  AuthModel({
    this.name,
    this.number,
    this.email,
    this.password,
    this.corfirmPassword,
    this.uid,
    this.location,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      name: json["name"],
      number: json["number"],
      email: json["email"],
      location: json["location"],
      password: json["password"],
      corfirmPassword: json["confirmPassword"],
      uid: json["uid"],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "number": number,
      "email": email,
      "password": password,
      "confirmPasword": corfirmPassword,
      "location": location,
    };
  }
}
