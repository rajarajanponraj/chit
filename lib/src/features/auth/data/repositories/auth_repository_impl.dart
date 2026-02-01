import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:myapp/src/features/auth/data/models/user_model.dart';
import 'package:myapp/src/features/auth/domain/entities/user.dart';
import 'package:myapp/src/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  String? _verificationId;

  AuthRepositoryImpl(this._firebaseAuth);

  @override
  Stream<User?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((firebaseUser) {
      return firebaseUser == null
          ? null
          : UserModel.fromFirebaseUser(firebaseUser);
    });
  }

  @override
  Future<User?> get currentUser async {
    final firebaseUser = _firebaseAuth.currentUser;
    return firebaseUser == null
        ? null
        : UserModel.fromFirebaseUser(firebaseUser);
  }

  @override
  Future<void> signInWithEmail(String email) {
    throw UnimplementedError(); // Will implement later
  }

  @override
  Future<void> signInWithPhone(String phoneNumber) async {
    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (credential) async {
        await _firebaseAuth.signInWithCredential(credential);
      },
      verificationFailed: (e) {
        throw e;
      },
      codeSent: (verificationId, resendToken) {
        _verificationId = verificationId;
      },
      codeAutoRetrievalTimeout: (verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  @override
  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }

  @override
  Future<void> verifyEmailOtp(String email, String otp) {
    throw UnimplementedError(); // Will implement later
  }

  @override
  Future<void> verifyPhoneOtp(String verificationId, String otp) async {
    final credential = firebase_auth.PhoneAuthProvider.credential(
      verificationId: _verificationId!,
      smsCode: otp,
    );
    await _firebaseAuth.signInWithCredential(credential);
  }
}
