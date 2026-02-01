import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/src/features/auth/data/models/user_model.dart';
import 'package:myapp/src/features/auth/domain/entities/user.dart';
import 'package:myapp/src/features/customer/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseFirestore _firestore;

  UserRepositoryImpl(this._firestore);

  @override
  Future<User?> getUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromFirestore(doc);
    }
    return null;
  }

  @override
  Future<void> updateUser(User user) {
    return _firestore
        .collection('users')
        .doc(user.uid)
        .set((user as UserModel).toFirestore(), SetOptions(merge: true));
  }
}
