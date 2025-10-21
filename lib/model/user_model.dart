class UserModel {
  String name;
  String gender;
  String maritalStatus;
  String emailAddress;
  String phoneNumber;
  String email;
  String? imagePath;

  UserModel({
    required this.name,
    required this.gender,
    required this.maritalStatus,
    required this.emailAddress,
    required this.phoneNumber,
    required this.email,
    this.imagePath,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'gender': gender,
    'maritalStatus': maritalStatus,
    'emailAddress': emailAddress,
    'phoneNumber': phoneNumber,
    'email': email,
    'imagePath': imagePath,
  };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json['name'] ?? '',
    gender: json['gender'] ?? '',
    maritalStatus: json['maritalStatus'] ?? '',
    emailAddress: json['emailAddress'] ?? '',
    phoneNumber: json['phoneNumber'] ?? '',
    email: json['email'] ?? '',
    imagePath: json['imagePath'],
  );
}
