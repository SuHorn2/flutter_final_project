
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:untitled5/model/rent.dart';

part 'save_provider.g.dart';
@riverpod
class SaveNotifier extends _$SaveNotifier{

  @override
  Set<String>build(){
    final userId = FirebaseAuth.instance.currentUser?.uid;
    FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('savedPosts')
        .snapshots()
        .listen((snapshot) {
      final savedIds = snapshot.docs.map((doc) => doc.id).toSet();
      state = savedIds;
    });
    return{};
  }
  Future<void> toggle(Rent rent) async{
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final docRef = FirebaseFirestore.instance.collection('users').doc(userId).collection('savedPosts').doc(rent.id);
    if (state.contains(rent.id)) {
      await docRef.delete();
      state = {...state}..remove(rent.id);
    } else {
      await docRef.set({'savedAt': Timestamp.now()});
      state = {...state, rent.id!};
    }
  }
  bool isSaved(Rent rent) => state.contains(rent.id);
}