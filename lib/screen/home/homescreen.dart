import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:untitled5/model/rent.dart';
import 'package:untitled5/provider/rent_provider.dart';
import 'package:untitled5/provider/userPost_provider.dart';
import 'package:untitled5/screen/chat/chatscreen.dart';
import 'package:untitled5/screen/detail/detailscreen.dart';
import 'package:untitled5/screen/home/homecard.dart';
import 'package:untitled5/screen/profile/profilescreen.dart';
import 'package:untitled5/screen/save/savescreen.dart';
class Homescreen extends ConsumerStatefulWidget {
  const Homescreen({super.key});

  @override
  ConsumerState<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends ConsumerState<Homescreen> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      const ChatScreen(),
      const SaveScreen(),
      const Profilescreen(),
    ];
    return Scaffold(
      appBar: index == 0 ? AppBar(title: Text("Home")) : null,
      body: IndexedStack(
        index: index,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Save'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),

    );
  }
  Widget buildHome(){
    final allRents=ref.watch(userpostProvider).where((rent) => !rent.isPrivate).toList();
    final randomRent=List.of(allRents)..shuffle();
    final carouselRent=randomRent.take(5).toList();
    return Padding(
      padding:  EdgeInsets.all(8.0),
      child: ListView(
        children: [
          // search bar


          //Carousel
          CarouselSlider(
              items: carouselRent.map((rent){
                return GestureDetector(
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_)=>DetailScreen(rent: rent)
                      ),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child:
                      rent.imagePaths.isNotEmpty?
                        Image.network(
                          rent.imagePaths.first,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: Center(
                              child:
                                Icon(
                                  Icons.broken_image,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                            );
                          },
                        )
                        : Container(
                      color: Colors.grey[300],
                      child: Center(child: Icon(Icons.home)),
                    ),
                  ),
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
          SizedBox(height: 12,),
          // cart
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: allRents.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 columns
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.7, // adjust card height
            ),
            itemBuilder: (context, index) {
              return Homecard(allRents[index]);
            },
          ),
        ],
      )
    );
  }
}

