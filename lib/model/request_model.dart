class RequestModel {
  String? name;
  String? number;
  String? email;
  String? location;
  List<String>? issue;
  String? details;
  String? uid;

  RequestModel({
    this.location,
    this.issue,
    this.details,
    this.uid,
    this.name,
    this.number,
    this.email,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      name: json["name"],
      number: json["number"],
      email: json["email"],
      location: json["location"],
      issue: json["issue"],
      details: json["details"],
      uid: json["uid"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "number": number,
      "email": email,
      "location": location,
      "issue": issue,
      "details": details,
      "uid": uid,
    };
  }
}
