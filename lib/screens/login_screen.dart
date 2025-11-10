import 'package:flash_chat/components/rounded_textfield.dart';
import 'package:flash_chat/screens/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flash_chat/components/rounded_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const id = 'login_screen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _auth = FirebaseAuth.instance;
  late String email;
  late String password;
  bool showSpinner = false;

  void login({
    required BuildContext context,
    required String email,
    required String password
  }) async {
    setState(() => showSpinner = true);
    try {
      await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password,
      );
      Navigator.pushNamed(context, ChatScreen.id);
    } catch (e) {
      print(e);
      Alert(
        context: context,
        type: AlertType.error,
        title: 'Flash Chat',
        desc: 'Wrong email and/or password',
        buttons: [
          DialogButton(
            onPressed: () => Navigator.pop(context),
            width: 120,
            child: Text(
              'Cancel'.toUpperCase(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ), 
          ),
        ],
      ).show();
    }
    setState(() => showSpinner = false);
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
                onChanged: (value) {
                  email = value; 
                },
                hint: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 8.0),
              RoundedTextField(
                onChanged: (value) {
                  password = value;
                },
                hint: 'Enter your password',
                obscureText: true,
              ),
              SizedBox(height: 24.0),
              RoundedButton(
                onPressed: () => login(context: context, email: email, password: password),
                title: 'Log In'
              ),
            ],
          ),
        ),
      ),
    );
  }
}