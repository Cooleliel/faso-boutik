class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.city,
    required this.memberSince,
  });

  final String fullName;
  final String email;
  final String city;
  final int memberSince;

  String get initials {
    final List<String> parts = fullName.trim().split(' ');
    return parts.take(2).map((String p) => p[0].toUpperCase()).join();
  }
}
