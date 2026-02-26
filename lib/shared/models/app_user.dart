import 'user_role.dart';

class AppUser {
  final String id;
  final String email;
  final String displayName;
  final UserRole role;

  AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
  });

  bool get isAdmin => role == UserRole.admin;
  bool get isMerchant => role == UserRole.merchant;
  bool get isClient => role == UserRole.client;
}
