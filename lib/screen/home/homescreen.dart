import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:untitled5/model/rent.dart';
import 'package:untitled5/provider/userPost_provider.dart';
import 'package:untitled5/screen/chat/message_list_screen.dart';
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

  final TextEditingController _searchController = TextEditingController();
  String searchText = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      const MessageListScreen(),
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
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Save'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget buildHome() {
    final allRents = ref
        .watch(userpostProvider)
        .where((rent) => !rent.isPrivate)
        .toList();

    // SEARCH FILTER
    final filteredRents = allRents.where((rent) {
      if (searchText.isEmpty) return true;
      final q = searchText.toLowerCase();
      return (rent.title ?? '').toLowerCase().contains(q) ||
          (rent.location ?? '').toLowerCase().contains(q);
    })
        .take(5)
        .toList();

    final randomRent = List.of(allRents)..shuffle();
    final carouselRent = randomRent.take(5).toList();

    return Padding(
      padding: const EdgeInsets.all(8),
      child: ListView(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => searchText = value),
              decoration: InputDecoration(
                hintText: 'Search rentals...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchText.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => searchText = '');
                  },
                )
                    : null,
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          //  CAROUSEL
          if (searchText.isEmpty)
            CarouselSlider(
              items: carouselRent.map((rent) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(rent: rent),
                      ),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: rent.imagePaths.isNotEmpty
                        ? Image.network(
                      rent.imagePaths.first,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    )
                        : Container(
                      color: Colors.grey[300],
                      child: const Center(child: Icon(Icons.home)),
                    ),
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.85,
                autoPlayInterval: const Duration(seconds: 3),
              ),
            ),


          const SizedBox(height: 12),

          // NO RESULT MESSAGE
          if (filteredRents.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(
                child: Text(
                  "No rentals found",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
            ),

          // RENT CARDS
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredRents.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              return Homecard(filteredRents[index]);
            },
          ),
        ],
      ),
    );
  }
}
