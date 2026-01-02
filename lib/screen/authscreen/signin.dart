import 'package:flutter/material.dart';
import 'package:untitled5/services/auth_service.dart';
import 'package:untitled5/theme/styled_button.dart';
import 'package:untitled5/theme/styled_text.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final GlobalKey<FormState>_formKey=GlobalKey<FormState>();
  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _passwordController=TextEditingController();
  String? _errorFeedback;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            //intro text
            Center(child: StyleTitle("Sign in for a new account"),),
            SizedBox(height: 16,),

            //email address
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "Email",
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Please enter your Email";
                }
                return null; // no error
              },
            ),
            SizedBox(height: 16,),
            //password
            TextFormField(
              controller: _passwordController,
              obscureText: true, //hide the text that user height
              decoration: InputDecoration(
                labelText: "Password",
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Please enter your password";
                }
                if(value.length<8){
                  return "Password must be at least 8 chars long";
                }
                return null; // no error
              },
            ),
            SizedBox(height: 16,),

            //error feedback
            if(_errorFeedback!=null)
              Text(
                _errorFeedback!, // ! make it ask string value
                style: TextStyle(color: Colors.red),
              ),

            //submit button
            StyledButton(
              onPressed: ()async{
                setState(() {
                  _errorFeedback=null;
                });
                if(_formKey.currentState!.validate()){
                  final email = _emailController.text.trim();
                  final password = _passwordController.text.trim();
                  final user=await AuthService.signIn(email, password);
                  if(user==null){
                    _errorFeedback="Incorrect login credentials";
                  }
                }
              },
              child: StyleSubtitle("Sign In"),
            )
          ],
        ),
      ),
    );
  }
}
