import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';
import 'package:untitled5/model/rent.dart';
import 'package:untitled5/provider/userPost_provider.dart';
import 'package:untitled5/screen/post/updatePost_screen.dart';

import '../detail/detailscreen.dart';
class ProfileScreenCard extends ConsumerWidget {
  const ProfileScreenCard(this.rents,{super.key});
  final Rent rents;
  Future<String> getAddressFromLatLng(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
      }
      return "Unknown location";
    } catch (e,stack) {
      print("Reverse geocoding failed: $e\n$stack");
      return "Error fetching location";
    }

  }
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: (){
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_)=>DetailScreen(rent: rents)
          ),
        );
      },
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // image placeholder
              Container(
                height: 132,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                clipBehavior: Clip.hardEdge,
                child: rents.imagePaths.isNotEmpty
                    ? Image.network(
                  rents.imagePaths.first,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 40,
                        color: Colors.grey,
                      ),
                    );
                  },
                )
                    : Center(
                  child: Icon(Icons.image_not_supported),
                ),
              ),
              SizedBox(height: 8,),
              // title
              Text(
                rents.title,
                style:  TextStyle(fontWeight: FontWeight.w600),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),

              // Address
              FutureBuilder<String>(
                future: getAddressFromLatLng(rents.latitude, rents.longitude),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Text(
                      "Loading...",
                      style: TextStyle(fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    );
                  } else if (snapshot.hasError) {
                    return Text(
                      "Error",
                      style: TextStyle(fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    );
                  } else {
                    return Text(
                      snapshot.data ?? "No address found",
                      style: TextStyle(fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    );
                  }
                },
              ),
              // price
              SizedBox(height: 4),
              Text(
                rents.price,
                style: TextStyle(fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('dd/MM/yyyy').format(rents.createdAt),
                    style: TextStyle(fontSize: 11),
                  ),

                  Icon(rents.isPrivate ? Icons.person : Icons.public),
                  PopupMenuButton(
                    icon: Icon(Icons.more_vert),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(Icons.update),
                            SizedBox(width: 8),
                            Text("Update")
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => UpdatePostScreen(rent: rents)),
                          );
                        },
                      ),
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(rents.isPrivate ? Icons.person : Icons.public),
                            SizedBox(width: 8),
                            Text(rents.isPrivate ? "Private" : "Public")
                          ],
                        ),
                        onTap: () {
                          ref.read(userpostProvider.notifier).togglePrivate(rents);
                        },
                      ),
                      PopupMenuItem(
                        child:  Row(
                          children: [
                            Icon(Icons.delete),
                            SizedBox(width: 8),
                            Text("Delete")
                          ],
                        ),
                        onTap: () {
                          ref.read(userpostProvider.notifier).removeRent(rents.id!);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      )
      ,
    );
  }
}
