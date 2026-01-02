import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:untitled5/model/user.dart';

final userProvider= StreamProvider.autoDispose<AuthUser?>((ref){
  final user=FirebaseAuth.instance.currentUser;
  if (user == null) return Stream.value(null); // no logged-in user

  // listen to the Firestore document for this user
  return FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots()
      .map((snapshot) {
    if (snapshot.exists) {
      final data=snapshot.data()!;
      return AuthUser(
        uid: user.uid,
        email: user.email!,
        firstname: data['firstname'] ?? "No First Name",
        lastname: data['lastname'] ?? "No Last Name",
      );
    }
    return null;
  });
});