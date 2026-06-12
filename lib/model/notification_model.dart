class NotificationModel {
  String? heading;
  String? content;

  NotificationModel({this.heading, this.content});

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      heading: json["heading"],
      content: json["content"],
    );
  }

  Map<String, dynamic> toJson() {
    return {"heading": heading, "content": content};
  }
}
