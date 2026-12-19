import 'package:serverpod/serverpod.dart';

/// Central authorization policy for Satark.
///
/// Design decision (locked via /grill-me):
/// - Triage & Community Threat Radar allow anonymous access (zero friction
///   for panicked users and hackathon judges).
/// - Personal History & Family Circle endpoints require an authenticated user.
class AuthGuard {
  const AuthGuard._();

  /// Returns the authenticated user's identifier, or null for anonymous guests.
  static String? optionalUserId(Session session) {
    return session.authenticated?.userIdentifier;
  }

  /// Ensures a request comes from an authenticated user and returns their ID.
  static String requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw StateError('Authentication is required for this action.');
    }
    return userId;
  }
}
