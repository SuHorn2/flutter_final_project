import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:untitled5/model/rent.dart';
import 'package:untitled5/theme/styled_text.dart';
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key,required this.rent});
  final Rent rent;

  @override
  Widget build(BuildContext context) {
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
    //map
    final LatLng initialPosition=LatLng(rent.latitude, rent.longitude);
    final rentImg= List<String>.from(rent.imagePaths);

    return Scaffold(
      appBar: AppBar(title: Text("Detail"),),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //carousel
            CarouselSlider(
              items: rentImg.map((imgUrl){
                return ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child:Image.network(
                      imgUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                    )
                );
              }
              ).toList(),
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.85,
                autoPlayInterval: Duration(seconds: 3),
              ),
            ),
            SizedBox(height: 12),
            //title
              StyleTitle("${rent.price}\$"),
            SizedBox(height: 10),
              StyleSubtitle(rent.title),
            SizedBox(height: 10),
            FutureBuilder<String>(
              future: getAddressFromLatLng(rent.latitude, rent.longitude),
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
            SizedBox(height: 10),

              StyledText(DateFormat('dd/MM/yyyy').format(rent.createdAt),),
            SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 1,
              color: Colors.black,
            ),
            SizedBox(height: 12),
            //overview
            StyleTitle("Overview"),
            SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StyleSubtitle("Bedroom"),
                      SizedBox(height: 12),
                      StyledText("${rent.bedroom}"),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StyleSubtitle("Bathroom"),
                      SizedBox(height: 12),
                      StyledText("${rent.bathroom}"),
                      Container(
                        height: 2,
                        color: Colors.black,
                      ),
                    ],
                  )
                ],
              ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StyleSubtitle("Area"),
                    SizedBox(height: 12),
                    StyledText("${rent.area} m²"),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StyleSubtitle("Flor Level"),
                    SizedBox(height: 12),
                    StyledText("${rent.floorLevel}"),
                  ],
                )
              ],
            ),
            SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 1,
              color: Colors.black,
            ),
            SizedBox(height: 12),
            //map

            StyleTitle("Map"),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 200,
              child: GoogleMap(
                initialCameraPosition: CameraPosition(target: initialPosition,zoom: 14),
                markers: {
                  Marker(
                    markerId: MarkerId('rentMarker'),
                    position: initialPosition,
                  ),
                },
              ),
            ),
            SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 1,
              color: Colors.black,
            ),


            //Profile

            //message
          ],
        ),
      ),
    );
  }
}
