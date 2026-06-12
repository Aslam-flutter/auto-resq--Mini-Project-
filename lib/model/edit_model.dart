class EditModel {
  String? name;
  String? number;
  String? email;
  String? location;

  EditModel({this.location, this.name, this.email, this.number});

  factory EditModel.fromJson(Map<String, dynamic> json) {
    return EditModel(
      name: json["name"],
      number: json["number"],
      email: json["email"],
      location: json["location"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "number": number,
      "email": email,
      "location": location,
    };
  }
}
