class SignUpData {
  const SignUpData({
    required this.documentTypeId,
    required this.idCard,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.password,
    this.displayName,
  });

  final int documentTypeId;
  final String idCard;
  final String email;
  final String firstName;
  final String lastName;
  final String password;
  final String? displayName;
}
