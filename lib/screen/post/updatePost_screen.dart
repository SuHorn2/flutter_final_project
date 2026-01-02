import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart%20';
import 'package:untitled5/model/rent.dart';
import 'package:untitled5/provider/userPost_provider.dart';
import 'package:uuid/uuid.dart';
import '../../theme/styled_text.dart';
import '../profile/profilescreen.dart';
class UpdatePostScreen extends ConsumerStatefulWidget {
  const UpdatePostScreen({super.key,required this.rent});
  final Rent rent;

  @override
  ConsumerState<UpdatePostScreen> createState() => _UpdatePostScreenState();
}

class _UpdatePostScreenState extends ConsumerState<UpdatePostScreen> {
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
  late TextEditingController _titleController;
  late TextEditingController _priceController;
  late TextEditingController _bedroomController;
  late TextEditingController _bathroomController;
  late TextEditingController _areaController;
  late TextEditingController _floorLevelController;

  final ImagePicker _picker=ImagePicker();
  List<XFile> images=[];
  Future<void> _pickImages() async{

    //Check limit BEFORE opening gallery
    if (images.length >= 5){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You can upload only up to 5 images.")),
      );
      return;// mean to stop here not need to run the rest of the if images > 5
    }
    final List<XFile> selectedImages= await _picker.pickMultiImage();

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
  late LatLng initialPosition= LatLng(widget.rent.latitude, widget.rent.longitude);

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
  void initState() {
    super.initState();

    final rent = widget.rent;

    _titleController = TextEditingController(text: rent.title);
    _priceController = TextEditingController(
      text: rent.price.replaceAll(RegExp(r'[^0-9]'), ''),
    );
    _bedroomController = TextEditingController(text: rent.bedroom.toString());
    _bathroomController = TextEditingController(text: rent.bathroom.toString());
    _areaController = TextEditingController(text: rent.area.toString());
    _floorLevelController =
        TextEditingController(text: rent.floorLevel.toString());

    // preload images
    images = rent.imagePaths.map((e) => XFile(e)).toList();

    // preload map
    _selectedLocation = LatLng(rent.latitude, rent.longitude);
    _markers.add(
      Marker(
        markerId: const MarkerId('saved_marker'),
        position: _selectedLocation!,
      ),
    );

    // preload URL
    _textController.text = _latLngToUrl(_selectedLocation!);
  }
  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _bedroomController.dispose();
    _bathroomController.dispose();
    _areaController.dispose();
    _floorLevelController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: Text('Update Post'),
          centerTitle: true,
          backgroundColor: Colors.grey[200],
        ),
      body:ListView(
        padding: EdgeInsets.all(16),
        children: [
          Form(
            key: _formGlobalKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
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
                TextFormField(
                  controller: _priceController,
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
                StyleTitle("Overview"),
                Row(
                  children: [
                    Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextFormField(
                              controller: _bedroomController,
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
                              controller: _bathroomController,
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
                Row(
                  children: [
                    Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextFormField(
                              controller: _areaController,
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
                              controller: _floorLevelController,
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
                            //there is two type of image one form firebase one from local
                            child: images[index].path.startsWith("http")?
                                Image.network(
                                  images[index].path,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Center(
                                      child: Icon(
                                        Icons.broken_image,
                                        size: 40,
                                        color: Colors.grey,
                                      ),
                                    );
                                  }
                                  ):Image.file(
                                File(images[index].path),
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Center(
                                    child: Icon(
                                    Icons.broken_image,
                                    size: 40,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            )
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
                        initialCameraPosition: CameraPosition(target: initialPosition,zoom: 14),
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
                      List<String> oldImageUrls = widget.rent.imagePaths;
                      List<XFile> newPickedImages = images.where((img) => !img.path.startsWith("http")).toList();
                      List<String> remainingOldUrls = images.where((img) => img.path.startsWith("http")).map((e) => e.path).toList();

                      final removedImages = oldImageUrls.where((url) => !remainingOldUrls.contains(url)).toList();
                      for (var url in removedImages) {
                        try {
                          final ref = FirebaseStorage.instance.refFromURL(url);
                          await ref.delete();
                        } catch (e) {
                          null;
                        }
                      }
                      List<String> uploadedUrls = [];
                      for (var image in newPickedImages) {
                        final fileName = "${DateTime.now().millisecondsSinceEpoch}_${image.name}";
                        final ref = FirebaseStorage.instance.ref().child('posts/${widget.rent.id}/$fileName');
                        final uploadTask = await ref.putFile(File(image.path));
                        final url = await uploadTask.ref.getDownloadURL();
                        uploadedUrls.add(url);
                      }
                      final allImageUrls = [...remainingOldUrls, ...uploadedUrls];

                      final newRent=Rent
                        (
                        id:widget.rent.id,
                        userId: currentUserId,
                        title: _title,
                        price: "${_price!} USD",
                        bedroom: _bedroom!,
                        bathroom: _bathroom!,
                        area: _area!,
                        floorLevel: _floorLevel!,
                        imagePaths: allImageUrls,
                        latitude: _selectedLocation!.latitude,
                        longitude: _selectedLocation!.longitude,
                        isPrivate: false,
                        createdAt:  widget.rent.createdAt,
                      );
                      await ref.read(userpostProvider.notifier).updateRent(newRent);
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
                    child: StyleTitle("Update"),

                  ),
                ),

              ],
            ),
          )
        ],
      ) ,
    );
  }
}
