import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:untitled5/model/user.dart';

// when we change login or user
final authProvider= StreamProvider.autoDispose<AuthUser?>((ref) async*{ // when we stop user it dispose // * mean that not return one value
  // create a stream that provides continues value
  final Stream<AuthUser?> userStream =FirebaseAuth.instance.authStateChanges().map((user){
    if(user !=null){
      return AuthUser(
        uid: user.uid,
        email:user.email!,
      );
    }
    return null;
  });
  //yield that value
  await for(final user in userStream){
    yield user;
  }
});