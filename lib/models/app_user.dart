class AppUser {
  const AppUser({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.role,
    this.starCitizenHandle = '',
    this.discordName = '',
    this.bio = '',
    this.timezone = '',
    this.gameplayRoles = const [],
  });

  final String uid;
  final String displayName;
  final String email;
  final String role;
  final String starCitizenHandle;
  final String discordName;
  final String bio;
  final String timezone;
  final List<String> gameplayRoles;
}
