class UserData {
  final String name;
  final String email;
  final String phone;
  final String gender;

  UserData({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'gender': gender,
    };
  }

  factory UserData.fromControllers({
    required nameController,
    required emailController,
    required phoneController,
    required String gender,
  }) {
    return UserData(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      gender: gender,
    );
  }
}