import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/riverpod.dart';
import 'package:untitled5/model/user.dart';
import 'package:untitled5/provider/auth_provider.dart';
import 'package:untitled5/screen/authscreen/welcome.dart';
import 'package:untitled5/screen/home/homescreen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// ...

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
      ProviderScope(
        child:MyApp() ,
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Consumer(
          builder: (context, ref, child){
            final AsyncValue<AuthUser?> user= ref.watch(authProvider);
            return user.when(
              data: (value){
                if(value==null){
                  return WelcomeScreen();
                }
                return Homescreen();
              },
              error: (error,_)=>Text('Error loading auth status...'),
              loading: ()=> Text("Loading..."),
            );
          }
      ),
    );
  }
}