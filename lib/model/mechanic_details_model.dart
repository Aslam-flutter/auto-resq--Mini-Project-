class MechanicDetailsModel {
  String? workShopName;
  String? workShopAddress;
  String? experience;
  String? idProof;
  List<String>? specializations;
  int? isAdminAcccept;
  int? isdetailsCompleted;

  MechanicDetailsModel({
    this.workShopName,
    this.workShopAddress,
    this.experience,
    this.idProof,
    this.specializations,
    this.isAdminAcccept,
    this.isdetailsCompleted,
  });

  factory MechanicDetailsModel.fromJson(Map<String, dynamic> json) {
    return MechanicDetailsModel(
      workShopName: json['workShopName'],
      workShopAddress: json['workShopAddress'],
      experience: json['experience'],
      idProof: json['idProof'],
      specializations: json['specializations'] != null
          ? List<String>.from(json['specializations'])
          : [],
      isAdminAcccept: 0,
      isdetailsCompleted: 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'workShopName': workShopName,
      'workShopAddress': workShopAddress,
      'experience': experience,
      'idProof': idProof,
      'specializations': specializations,
      'isAdminAccept': isAdminAcccept,
      'isDetailsCompleted': isdetailsCompleted,
    };
  }
}
