class AuthUser {
  AuthUser(
        {
        required this.uid,
        required this.email,
        this.firstname,
        this.lastname
        }
      );
  final String uid;
  final String email;
  final String? firstname;
  final String? lastname;
}