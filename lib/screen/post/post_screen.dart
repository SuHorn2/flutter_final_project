import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart%20';
import 'package:untitled5/model/rent.dart';
import 'package:untitled5/provider/rent_provider.dart';
import 'package:untitled5/provider/userPost_provider.dart';
import 'package:untitled5/screen/profile/profilescreen.dart';
import 'package:untitled5/theme/styled_text.dart';
import 'package:uuid/uuid.dart';

class PostScreen extends ConsumerStatefulWidget {
  const PostScreen({super.key});

  @override
  ConsumerState<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends ConsumerState<PostScreen> {
  String get currentUserId {
    final user = FirebaseAuth.instance.currentUser;
    return user!.uid;
  }
  final _formGlobalKey=GlobalKey<FormState>();
  String _title="";
  int? _price;
  int? _bedroom;
  int? _bathroom;
  int? _area;
  int? _floorLevel;
  LatLng? _selectedLocation;


  //image picker
  final ImagePicker _picker=ImagePicker();
  List<XFile> images=[];

  Future<void> _pickImages() async{

    //Check limit BEFORE opening gallery
    if (images.length >= 5){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You can upload only up to 5 images.")),
      );
      return;// mean to stop here not need to run the rest of the if images > 5
    }
    final List<XFile>? selectedImages= await _picker.pickMultiImage();
    if (selectedImages == null || selectedImages.isEmpty) return;
    if (!mounted) return;
    final newImages=[...images,...selectedImages];

    if(newImages.length>5){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Only the first 5 images will be kept.")),);
    }
    setState(() {
      images=newImages.take(5).toList();
    });

  }
  void removeImage(int index){
    setState(() {
      images.removeAt(index);
    });
  }
  //map variable
  late GoogleMapController _controller;
  final TextEditingController _textController = TextEditingController();
  final Set<Marker> _markers={};
  static const LatLng _initialPosition= LatLng(37.42796133580664, -122.085749655962);

  // Convert LatLng to Google Maps URL
  String _latLngToUrl(LatLng position){
    return "https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}";
  }

  // Convert Google Maps URL to LatLng
  LatLng? _urlToLatLng(String url){  //LatLng? mean function may return null
    try{
      final uri = Uri.parse(url);
      final query=uri.queryParameters['query'];
      if (query != null) {
        final parts = query.split(',');
        double lat = double.parse(parts[0]);
        double lng = double.parse(parts[1]);
        return LatLng(lat, lng);
      }

    }catch(e){
      print("Invalid URL: $e");
    }
    return null;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Post'),
        centerTitle: true,
        backgroundColor: Colors.grey[200],
      ),
      body: ListView(padding: EdgeInsets.all(16),
        //child: Column(
          children: [
            Form(
              key: _formGlobalKey,
              child: Column(
                children: [
                  //room title
                  TextFormField(
                    decoration:  InputDecoration(
                      label: StyleTitle("Title"),
                    ),
                    validator: (value){
                      if (value==null || value.isEmpty){
                        return "you must enter a value for the title.";
                      }
                      return null;
                    },
                    onSaved: (value){
                      _title=value!;
                    },
                  ),
                  SizedBox(height: 20,),
                  //room price
                  TextFormField(
                    decoration:  InputDecoration(
                      label: StyleTitle("Price"),
                    ),
                    validator: (value){
                      if (value==null || value.isEmpty){
                        return "you must enter a value for the title.";
                      }
                      return null;
                    },
                    onSaved: (value){
                      _price = int.tryParse(value!);
                    },
                  ),
                  SizedBox(height: 20,),
                  //overview
                  StyleTitle("Overview"),
                  SizedBox(height: 20,),
                  // Bedrooms & Bathroom
                  Row(
                    children: [
                      Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                decoration:  InputDecoration(
                                  label: StyleSubtitle("Bedroom"),
                                  isDense: true
                                  ,
                                ),
                                validator: (value){
                                  if (value==null || value.isEmpty){
                                    return "you must enter a value for the title.";
                                  }
                                  return null;
                                },
                                onSaved: (value){
                                  _bedroom = int.tryParse(value!);;
                                },
                              ),

                            ],
                          )
                      ),
                      SizedBox(width: 12),
                      Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                decoration: InputDecoration(
                                  label: StyleSubtitle("Bathroom"),
                                  isDense: true
                                  ,
                                ),
                                validator: (value){
                                  if (value==null || value.isEmpty){
                                    return "you must enter a value for the title.";
                                  }
                                  return null;
                                },
                                onSaved: (value){
                                  _bathroom = int.tryParse(value!);
                                },
                              ),

                            ],
                          )
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),
                    //Area & floorLevel
                  Row(
                    children: [
                      Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                decoration:  InputDecoration(
                                  label: StyleSubtitle("Area"),
                                  isDense: true
                                  ,
                                ),
                                validator: (value){
                                  if (value==null || value.isEmpty){
                                    return "you must enter a value for the title.";
                                  }
                                  return null;
                                },
                                onSaved: (value){
                                  _area = int.tryParse(value!);
                                },
                              ),

                            ],
                          )
                      ),
                      SizedBox(width: 12),
                      Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                decoration:  InputDecoration(
                                  label: StyleSubtitle("Floor Level"),
                                  isDense: true
                                  ,
                                ),
                                validator: (value){
                                  if (value==null || value.isEmpty){
                                    return "you must enter a value for the title.";
                                  }
                                  return null;
                                },
                                onSaved: (value){
                                  _floorLevel=int.tryParse(value!);
                                },
                              ),

                            ],
                          )
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),
                  //room img
                  StyleTitle("Images"),
                  SizedBox(height: 20,),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: images.length + 1, // +1 for the add button
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      if (index == images.length) {
                        // Last cell: the + button
                        return GestureDetector(
                          onTap: _pickImages,
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.add, size: 40),
                          ),
                        );
                      } else {
                        // Show image with remove button
                        return Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(images[index].path),
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            ),
                            Positioned(
                              right: 5,
                              top: 5,
                              child: GestureDetector(
                                onTap: () => removeImage(index),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.black54,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                    },
                  ),

                  //room map
                  SizedBox(height: 20,),
                  StyleTitle("Map"),
                  SizedBox(height: 20,),

                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 200,
                        child: GoogleMap(
                          initialCameraPosition: CameraPosition(target: _initialPosition,zoom: 14),
                          markers: _markers,
                          onMapCreated: (controller)=>_controller= controller,
                          onTap: (position){
                            setState(() {
                              _selectedLocation=position;
                              _markers.clear();  //remove old mark
                              _markers.add(Marker(  //add new mark
                                markerId: MarkerId('tapped_marker'),
                                position: position,
                                infoWindow: InfoWindow(title: "tapped location"),
                              ));
                              // Show URL in TextField
                              _textController.text = _latLngToUrl(position);
                            });
                          },
                        ),
                      ),
                      Padding(padding: EdgeInsets.all(8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _textController,
                                decoration:  InputDecoration(
                                  labelText: "Paste Google Maps URL here",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.search),
                              onPressed: (){
                                final latLng= _urlToLatLng(_textController.text);
                                if(latLng !=null){
                                  setState(() {
                                    _markers.clear();
                                    _markers.add(Marker(
                                      markerId: MarkerId("url_marker"),
                                      position: latLng,
                                      infoWindow: InfoWindow(title: "URL Location"),
                                    ));
                                    // move camera to new position
                                    _controller.animateCamera(
                                      CameraUpdate.newLatLng(latLng),
                                    );
                                  });
                                }else{
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Invalid Google Maps URL")),
                                  );
                                }
                              },
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  //post button
                  SizedBox(height: 20,),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child:FilledButton(
                      onPressed: () async{
                        if(!_formGlobalKey.currentState!.validate())return;
                        // if (images.isEmpty || _selectedLocation == null) {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     const SnackBar( content: Text("Image & location required")),
                        //   );
                        //   return;
                        // }
                        _formGlobalKey.currentState!.save();
                        final newRent=Rent
                          (
                          id:"",
                          userId: currentUserId,
                          title: _title,
                          price: "${_price!} USD",
                          bedroom: _bedroom!,
                          bathroom: _bathroom!,
                          area: _area!,
                          floorLevel: _floorLevel!,
                          imagePaths: images.map((e) => e.path).toList(),
                          latitude: _selectedLocation!.latitude,
                          longitude: _selectedLocation!.longitude,
                          isPrivate: false,
                          createdAt:  DateTime.now(),
                        );
                        await ref.read(userpostProvider.notifier).addRent(newRent);
                        // for (int i = 0; i < rents.length; i++) {
                        //   final r = rents[i];
                        //   print("${i + 1}. ${r.title}");
                        //   print("   Price: ${r.price}");
                        //   print("   Bedroom/Bathroom: ${r.bedroom}/${r.bathroom}");
                        //   print("   Area/Floor: ${r.area}/${r.floorLevel}");
                        //   print("   Latitude/Longitude: ${r.latitude}, ${r.longitude}");
                        //   print("   Images (${r.imagePaths.length}): ${r.imagePaths}");
                        //   print("   Created At: ${r.createdAt}");
                        // }
                        if (!mounted) return;
                        Navigator.pop(context);
                      },
                      style: FilledButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                color: Colors.black,
                                width: 1,
                              )
                          )
                      ),
                      child: StyleTitle("Post"),

                    ),
                  ),
                ],
              ),
            )
          ],
      //),
      ),
    );
  }
}
