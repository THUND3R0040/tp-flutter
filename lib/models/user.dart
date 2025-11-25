class User {
  String fullName;
  String email;

  User({
    required this.fullName,
    required this.email,
  });

  // Optional helper constructors
  User.empty()
      : fullName = "",
        email = "";
}
