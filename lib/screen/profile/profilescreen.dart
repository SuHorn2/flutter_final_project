import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:untitled5/provider/rent_provider.dart';
import 'package:untitled5/provider/userPost_provider.dart';
import 'package:untitled5/provider/user_provider.dart';
import 'package:untitled5/screen/home/homecard.dart';
import 'package:untitled5/screen/home/homescreen.dart';
import 'package:untitled5/screen/post/post_screen.dart';
import 'package:untitled5/screen/profile/profileScreenCard.dart';
import 'package:untitled5/services/auth_service.dart';
import 'package:untitled5/theme/styled_text.dart';
class Profilescreen extends ConsumerStatefulWidget {
  const Profilescreen({super.key});

  @override
  ConsumerState<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends ConsumerState<Profilescreen> {
  @override
  Widget build(BuildContext context) {
    final currentUserAsync = ref.watch(userProvider);
    final allPost=ref.watch(userpostProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Your Profile"),),
      body: Padding(
          padding: EdgeInsets.all(8.0),
        child: currentUserAsync.when(
            data: (currentUserAsync){
              if(currentUserAsync==null){
                return Center(child: Text("Not Log in"),);
              }
              final userPosts=allPost.where((rent)=>rent.userId==currentUserAsync.uid).toList();
              return Column(
                children: [
                  // Profile
                  Text(
                    "Hello, ${currentUserAsync.lastname}, ${currentUserAsync.lastname}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  //post place
                  StyleTitle("this profile"),
                  ElevatedButton(
                      onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context){
                          return PostScreen();
                        }
                        ),
                        );
                      },
                      child: Text("post")),
                  ElevatedButton(
                      onPressed: (){
                        AuthService.signOut();
                      },
                      child: Text("SignOut")),

                  //card
                  Expanded(
                    child: userPosts.isEmpty
                        ? const Center(child: Text("No Post yet"))
                        :GridView.builder(
                      itemCount:userPosts.length,
                      gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (context, index) {
                        return ProfileScreenCard(userPosts[index]);
                      },
                    ),
                  )
                ],
              );
            },
          error: (error,_)=>Text('Error loading auth status...'),
          loading: ()=> Text("Loading..."),
        ),
      )
    );
  }
}
