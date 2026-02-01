import 'package:myapp/src/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Stream<User?> get authStateChanges;
  Future<User?> get currentUser;
  Future<void> signInWithEmail(String email);
  Future<void> verifyEmailOtp(String email, String otp);
  Future<void> signInWithPhone(String phoneNumber);
  Future<void> verifyPhoneOtp(String verificationId, String otp);
  Future<void> signOut();
}
