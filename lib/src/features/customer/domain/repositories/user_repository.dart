import 'package:myapp/src/features/auth/domain/entities/user.dart';

abstract class UserRepository {
  Future<User?> getUser(String uid);
  Future<void> updateUser(User user);
}
