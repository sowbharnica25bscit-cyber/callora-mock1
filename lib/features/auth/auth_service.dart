/// Result returned by Callora authentication operations.
class AuthResult {
  const AuthResult.success({required this.userId})
      : isSuccess = true,
        errorMessage = null;

  const AuthResult.failure(this.errorMessage)
      : isSuccess = false,
        userId = null;

  final bool isSuccess;
  final String? userId;
  final String? errorMessage;
}

/// Abstract authentication service supporting email, phone, and Google flows.
abstract interface class AuthService {
  Future<AuthResult> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AuthResult> signInWithPhone({required String phoneNumber});

  Future<AuthResult> signInWithGoogle();

  Future<AuthResult> sendPasswordReset({required String email});
}

/// Local mock implementation of [AuthService] for development and testing.
class MockAuthService implements AuthService {
  const MockAuthService({
    this.latency = const Duration(milliseconds: 50),
    this.forcedError,
  });

  final Duration latency;
  final String? forcedError;

  @override
  Future<AuthResult> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(latency);
    if (forcedError != null) return AuthResult.failure(forcedError);
    return AuthResult.success(userId: 'email:${email.trim()}');
  }

  @override
  Future<AuthResult> signInWithPhone({required String phoneNumber}) async {
    await Future<void>.delayed(latency);
    if (forcedError != null) return AuthResult.failure(forcedError);
    return AuthResult.success(userId: 'phone:${phoneNumber.trim()}');
  }

  @override
  Future<AuthResult> signInWithGoogle() async {
    await Future<void>.delayed(latency);
    if (forcedError != null) return AuthResult.failure(forcedError);
    return const AuthResult.success(userId: 'google:demo-user');
  }

  @override
  Future<AuthResult> sendPasswordReset({required String email}) async {
    await Future<void>.delayed(latency);
    if (forcedError != null) return AuthResult.failure(forcedError);
    return AuthResult.success(userId: 'reset:${email.trim()}');
  }
}
