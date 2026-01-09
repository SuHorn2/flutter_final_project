import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled5/model/user.dart';

class AuthService {
  static final FirebaseAuth _firebaseAuth= FirebaseAuth.instance; // in future anything concern with firebase we need to do with this. such as sign in sign out
  static final FirebaseFirestore _firestore= FirebaseFirestore.instance;
  // sign up new user
  static Future<AuthUser?> signUp(String email, String password,String? firstname, String? lastname,) async{ // AppUser? mean value can be null
    try{
      final UserCredential credential =await _firebaseAuth.
      createUserWithEmailAndPassword(
          email: email,
          password: password
      );
      if(credential.user!= null){
        final uid = credential.user!.uid;
        await _firestore.collection('users').doc(uid).set({
          'email': credential.user!.email,
          'firstname': firstname,
          'lastname': lastname,
        });
        return AuthUser(
          uid: credential.user!.uid,
          email: credential.user!.email!,
          firstname: firstname,
          lastname: lastname,
        );
      }
      return null;
    }catch(e){
      return null;
    }
  }

  // log user out
  static Future<void> signOut() async{
    await _firebaseAuth.signOut();
  }
  //sign user in
  static Future<AuthUser?> signIn(String email, String password) async{ // AppUser? mean value can be null
    try{
      final UserCredential credential =await _firebaseAuth.
      signInWithEmailAndPassword(
          email: email,
          password: password
      );
      if(credential.user!= null){
        return AuthUser(
            uid: credential.user!.uid,
            email: credential.user!.email!
        );
      }
      return null;
    }catch(e){
      return null;
    }
  }
  static Future<void> updateUserName(String firstname, String lastname,) async {
    final User? user = _firebaseAuth.currentUser;
    if (user == null) return;
    await _firestore.collection('users').doc(user.uid).update({
      'firstname': firstname,
      'lastname': lastname,
    });
  }


}