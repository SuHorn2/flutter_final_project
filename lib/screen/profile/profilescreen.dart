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
    //update user name
    void showUpdateNameDialog(BuildContext context,String currentFirstName, String currentLastName) {
      final TextEditingController firstNameController = TextEditingController(text: currentFirstName);
      final TextEditingController lastNameController = TextEditingController(text: currentLastName);
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title:  Text("Update Name"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: firstNameController,
                  decoration:  InputDecoration(
                    labelText: "First Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                 SizedBox(height: 10),
                TextField(
                  controller: lastNameController,
                  decoration:  InputDecoration(
                    labelText: "Last Name",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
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
                child:  Text("Cancel"),
              ),
              // Update button
              ElevatedButton(
                onPressed: () async {
                  final firstName = firstNameController.text.trim();
                  final lastName = lastNameController.text.trim();

                  if (firstName.isEmpty || lastName.isEmpty) {
                    return;
                  }
                  await AuthService.updateUserName(firstName, lastName);

                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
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
                child:  Text("Update"),
              ),
            ],
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Your Profile"),),
      body: Padding(
          padding: EdgeInsets.all(8.0),
        child: currentUserAsync.when(
            data: (currentUserAsync){
              void _showMoreDialog(BuildContext context) {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title:Text("Options"),
                      content: SizedBox(
                          width: double.maxFinite,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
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
                              onPressed:() {
                                Navigator.pop(context);
                                showUpdateNameDialog(context,currentUserAsync!.firstname?? "",currentUserAsync.lastname?? "" );
                              },
                              child: Text("Update"),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  foregroundColor: Colors.red,
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      side: BorderSide(
                                        color: Colors.black,
                                        width: 1,
                                      )
                                  )
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                AuthService.signOut();
                              },
                              child: Text("Sign Out"),
                            ),
                          ],
                        ),
                      )
                    );
                  },
                );
              }
              if(currentUserAsync==null){
                return Center(child: Text("Not Log in"),);
              }
              final userPosts=allPost.where((rent)=>rent.userId==currentUserAsync.uid).toList();
              return Column(
                children: [
                  // Profile
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Hello, ${currentUserAsync.lastname} ${currentUserAsync.firstname}",
                          style:  TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        IconButton(
                          icon: Icon(Icons.more_vert), // 3 dots
                          onPressed: () {
                            _showMoreDialog(context);
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  // POST button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PostScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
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
                      child:  Text("Post"),

                    ),
                  ),

                  SizedBox(height: 10,),
                  StyleTitle("Your house"),
                  //card
                  Expanded(
                    child: userPosts.isEmpty
                        ?  Center(child: Text("No Post yet"))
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
