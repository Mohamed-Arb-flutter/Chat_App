import 'package:chatapp/firebase_options.dart';
import 'package:chatapp/pages/chat-page.dart';
import 'package:chatapp/pages/login-page.dart';
import 'package:chatapp/pages/register-page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const Chatapp());
}

class Chatapp extends StatelessWidget {
  const Chatapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        'loginpage': (context) => Loginpage(),
        Registerpage.id: (context) => Registerpage(),
        Chatpage.id: (context) => Chatpage(),
      },
      initialRoute: "loginpage",
    );
  }
}
