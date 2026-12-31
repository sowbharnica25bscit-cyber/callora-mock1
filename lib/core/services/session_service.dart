/// Resolved startup state used by [SplashScreen] to determine next route.
enum SessionStatus {
  unauthenticated,
  needsOnboarding,
  authenticated,
}

/// Resolves authentication and onboarding state during app startup.
abstract interface class SessionResolver {
  Future<SessionStatus> resolve();
}

/// Default local session resolver returning [SessionStatus.unauthenticated]
/// until persistent auth storage is integrated.
class DefaultSessionResolver implements SessionResolver {
  const DefaultSessionResolver({
    this.initialStatus = SessionStatus.unauthenticated,
  });

  final SessionStatus initialStatus;

  @override
  Future<SessionStatus> resolve() async => initialStatus;
}
