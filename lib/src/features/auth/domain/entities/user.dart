import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String uid;
  final String? email;
  final String? phoneNumber;
  final String? name;
  final String? profilePictureUrl;

  const User({
    required this.uid,
    this.email,
    this.phoneNumber,
    this.name,
    this.profilePictureUrl,
  });

  @override
  List<Object?> get props => [uid, email, phoneNumber, name, profilePictureUrl];
}
