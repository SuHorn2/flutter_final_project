import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:untitled5/provider/rent_provider.dart';
import 'package:untitled5/provider/save_provider.dart';
import 'package:untitled5/provider/userPost_provider.dart';
import 'package:untitled5/screen/home/homecard.dart';
class SaveScreen extends ConsumerStatefulWidget {
  const SaveScreen({super.key});

  @override
  ConsumerState<SaveScreen> createState() => _SaveScreenState();
}

class _SaveScreenState extends ConsumerState<SaveScreen> {
  @override
  Widget build(BuildContext context) {
    final savedIds = ref.watch(saveProvider);
    final allRents = ref.watch(userpostProvider);
    final savedRents = allRents.where((rent) => savedIds.contains(rent.id)).toList();
    return Scaffold(
      appBar: AppBar(title:Text("Save")),
      body: Padding(
        padding:  EdgeInsets.all(8.0),
        child: savedIds.isEmpty
            ? const Center(child: Text("No saved rents"))
            :GridView.builder(
              itemCount:savedRents.length,
              gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.7,
          ),
            itemBuilder: (context, index) {
              return Homecard(savedRents[index]);
            },
          ),
      ),
    );
  }
}
