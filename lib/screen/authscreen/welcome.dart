import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled5/screen/authscreen/signin.dart';
import 'package:untitled5/screen/authscreen/signup.dart';
import 'package:untitled5/theme/styled_text.dart';
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isSignUpForm=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StyleTitle('Flutter Auth'),
        backgroundColor: Colors.blue[500],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
            padding:  EdgeInsets.symmetric(vertical: 48, horizontal: 16),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  StyleTitle('Welcome.'),

                  // sign up screen
                  if(isSignUpForm)
                    Column(
                      children: [
                        SignUpForm(),
                        StyledText("Already have an account?"),
                        TextButton(
                            onPressed: (){
                              setState(() {
                                isSignUpForm =false;
                              });
                            },
                            child: Text("Sign in Instead", style: GoogleFonts.poppins(),)
                        )
                      ],
                    ),
                  if(!isSignUpForm)
                    Column(
                      children: [
                        SignInForm(),
                        StyledText("Need and account?"),
                        TextButton(
                            onPressed: (){
                              setState(() {
                                isSignUpForm =true;
                              });
                            },
                            child: Text("Sign up Instead", style: GoogleFonts.poppins(),)
                        )
                      ],
                    ),


                  // sign in screen
                ]
            )
        ),
      ),
    );
  }
}
