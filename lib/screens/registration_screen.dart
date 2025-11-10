import 'package:flash_chat/components/rounded_textfield.dart';
import 'package:flash_chat/screens/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flash_chat/components/rounded_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  static const id = 'registration_screen';

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _auth = FirebaseAuth.instance;
  bool showSpinner = false;
  late String email;
  late String password;

  void registration({
    required BuildContext context,
    required String email,
    required String password
  }) async {
    setState(() { 
      showSpinner = true; 
    });
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email, password: password
      );
      Navigator.pushNamed(context, ChatScreen.id);
    } catch (e) {
      print(e);
    }
    setState(() { 
      showSpinner = false; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ModalProgressHUD(
        inAsyncCall: showSpinner,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Flexible(
                child: Hero(
                  tag: 'logo',
                  child: SizedBox(
                    height: 200.0,
                    child: Image.asset('images/logo.png'),
                  ),
                ),
              ),
              SizedBox(height: 48.0),
              RoundedTextField(
                onChanged: (value) { email = value; },
                hint: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 8.0),
              RoundedTextField(
                onChanged: (value) { password = value; },
                hint: 'Enter your password',
                obscureText: true,
              ),
              SizedBox(height: 24.0),
              RoundedButton(
                onPressed: () => registration(
                  context: context,
                  email: email,
                  password: password),
                title: 'Register'),
            ],
          ),
        ),
      ),
    );
  }
}