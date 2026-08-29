import 'package:faso_boutik/features/profile/domain/user_profile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final Provider<UserProfile> profileProvider = Provider<UserProfile>((Ref ref) {
  return const UserProfile(
    fullName: 'Eliel COULIBALY',
    email: 'elielcoulibaly39@gmail.com',
    city: 'Ouagadougou',
    memberSince: 2026,
  );
});
