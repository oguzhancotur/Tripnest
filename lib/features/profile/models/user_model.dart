import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String? fullName;
  final String? email;
  final String? photoURL;
  final Timestamp? createdAt;
  final Timestamp? lastLogin;

  UserModel({
    required this.uid,
    this.fullName,
    this.email,
    this.photoURL,
    this.createdAt,
    this.lastLogin,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      fullName: data['fullName'] as String?,
      email: data['email'] as String?,
      photoURL: data['photoURL'] as String?,
      createdAt: data['createdAt'] as Timestamp?,
      lastLogin: data['lastLogin'] as Timestamp?,
    );
  }
}
