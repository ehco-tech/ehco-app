class SignupData {
  String? email;
  String? name;
  String? username;
  DateTime? birthDate;
  String? gender;
  String? password;
  String? confirmPassword;
  List<String> agreedTerms = [];
  List<String> selectedCategories = [];
  String? profileImageUrl;

  SignupData({
    this.email,
    this.name,
    this.username,
    this.birthDate,
    this.gender,
    this.password,
    this.confirmPassword,
    this.profileImageUrl
  });

  @override
  String toString() {
    return 'SignupData(email: $email, name: $name, username: $username, birthDate: $birthDate, gender: $gender, passwordSet: ${password != null}, agreedTerms: $agreedTerms, selectedCategories: $selectedCategories, hasProfileImage: ${profileImageUrl != null})';
  }
}
