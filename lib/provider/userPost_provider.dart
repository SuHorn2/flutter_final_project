import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:untitled5/model/rent.dart';

part 'userPost_provider.g.dart';

@riverpod
class UserpostNotifier extends _$UserpostNotifier{
  @override
  List<Rent>build(){
    fetchRents();
    return [

    ]; // if list return this
  }
  Future<void> addRent(Rent rent) async{
    final doc=await FirebaseFirestore.instance.collection('posts').add(
      {
        'userId': rent.userId,
        'title': rent.title,
        'price': rent.price,
        'bedroom': rent.bedroom,
        'bathroom': rent.bathroom,
        'area': rent.area,
        'floorLevel': rent.floorLevel,
        'imagePaths': [],
        'latitude': rent.latitude,
        'longitude': rent.longitude,
        'isPrivate': rent.isPrivate,
        'createdAt': Timestamp.fromDate(rent.createdAt),
      }
    );
    List<String> imageUrls = [];
    for (var image in rent.imagePaths) {
      final file = File(image);
      if (!file.existsSync()) continue;
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}';
      final ref = FirebaseStorage.instance.ref().child('posts/${doc.id}/$fileName');
      final uploadTask = await ref.putFile(file);
      final url = await uploadTask.ref.getDownloadURL();
      imageUrls.add(url);
    }
    if (imageUrls.isNotEmpty) {
      await doc.update({'imagePaths': imageUrls});
    }
   // state = [...state, rent.copyWithUI(id:doc.id)];
  }
  //fetch data
  Future<void> fetchRents() async {
    FirebaseFirestore.instance
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      final rents = snapshot.docs.map((doc) {
        final data = doc.data();
        return Rent(
          id: doc.id,
          userId: data['userId'] ?? '',
          title: data['title'] ?? '',
          price: data['price'] ?? '',
          bedroom: data['bedroom'] ?? 0,
          bathroom: data['bathroom'] ?? 0,
          area: data['area'] ?? 0,
          floorLevel: data['floorLevel'] ?? 0,
          imagePaths: List<String>.from(data['imagePaths'] ?? []),
          latitude: (data['latitude'] ?? 0.0).toDouble(),
          longitude: (data['longitude'] ?? 0.0).toDouble(),
          isPrivate: data['isPrivate'] ?? false,
          createdAt: (data['createdAt'] as Timestamp).toDate(),
        );
      }).toList();

      // Update Riverpod state
      state = rents;
    });
  }
  Future<void> updateRent(Rent updatedRent) async{
    await FirebaseFirestore.instance
        .collection('posts')
        .doc(updatedRent.id)
        .update({
      'title': updatedRent.title,
      'price': updatedRent.price,
      'bedroom': updatedRent.bedroom,
      'bathroom': updatedRent.bathroom,
      'area': updatedRent.area,
      'floorLevel': updatedRent.floorLevel,
      'imagePaths': updatedRent.imagePaths,
      'latitude': updatedRent.latitude,
      'longitude': updatedRent.longitude,
      'isPrivate': updatedRent.isPrivate,
    });
    state = [
      for (final rent in state)
        if (rent.id == updatedRent.id) updatedRent else rent
    ];
  }
  Future<void> removeRent(String id) async{
    final docRef= FirebaseFirestore.instance.collection('posts').doc(id);

    final snapshot = await docRef.get();
    if (!snapshot.exists) return;

    final data = snapshot.data()!;
    final List<String> imageUrls =
    List<String>.from(data['imagePaths'] ?? []);

    for (final url in imageUrls) {
      try {
        final ref = FirebaseStorage.instance.refFromURL(url);
        await ref.delete();
      } catch (e) {
        null;
      }
    }
    await docRef.delete();
    state = state.where((r) => r.id != id).toList();
  }
  Future<void> togglePrivate(Rent rent) async{
    final currentRent = state.firstWhere((r) => r.id == rent.id);
    final newValue = !currentRent.isPrivate;
    final docRef = FirebaseFirestore.instance.collection('posts').doc(rent.id);
    await docRef.update({
      'isPrivate': newValue,
    });
    state = [
      for (final r in state)
        if (r.id == rent.id) r.copyWith(isPrivate: newValue) else r
    ];
  }
}