import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:untitled5/model/rent.dart';
import 'package:untitled5/provider/rent_provider.dart';
import 'package:untitled5/provider/save_provider.dart';
import 'package:untitled5/screen/detail/detailscreen.dart';
import 'package:geocoding/geocoding.dart';
class Homecard extends ConsumerWidget {
  const Homecard(this.rents,{super.key});
  final Rent rents;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
    final saveRent=ref.watch(saveProvider);
    final isSaved = saveRent.contains(rents.id);
    //final allRents=ref.watch(rentProvider);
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
                  width: double.infinity,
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
                style: TextStyle(fontWeight: FontWeight.w600),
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
                  IconButton(
                    icon: Icon(
                        isSaved?Icons.bookmark : Icons.bookmark_border,size: 18 // in this condition we can use if in full form
                    ),
                    onPressed: (){
                      ref.read(saveProvider.notifier).toggle(rents);
                    },
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
