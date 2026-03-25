import 'package:chatapp/pages/chat-page.dart';
import 'package:chatapp/pages/constans.dart';
import 'package:chatapp/pages/register-page.dart';
import 'package:chatapp/widgets/custom-bouttm-.dart';
import 'package:chatapp/widgets/text-fildwidget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  String? email;
  String? password;
  GlobalKey<FormState> formkey = GlobalKey();
  bool isloding = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isloding,
      child: Scaffold(
        backgroundColor: kprimercolor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Form(
            key: formkey, // تم الربط بالـ formkey الصحيح
            child: ListView(
              children: [
                const SizedBox(height: 75),
                Image.asset('assets/images/scholar.png', height: 100),
                const Center(
                  child: Text(
                    'Schlor Chat',
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.white,
                      fontFamily: "Pacifico",
                    ),
                  ),
                ),
                const SizedBox(height: 75),
                const Row(
                  children: [
                    Text(
                      "LOGIN",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextFormfild(
                  Texthint: "Email",
                  onchange: (data) {
                    email = data;
                   // iD = email;
                  },
                ),
                const SizedBox(height: 20),
                TextFormfild(
                  
                  obscure: true,
                  Texthint: "Password",
                  onchange: (data) {
                    password = data;
                  },
                ),
                const SizedBox(height: 20),
                Custombouttm(
                  buttom: "Login",
                  ontap: () async {
                    if (formkey.currentState!.validate()) {
                      setState(() {
                        isloding = true;
                      });
                      try {
                        var auth = FirebaseAuth.instance;
                        await loginUser(auth);

                        // إيقاف التحميل عند النجاح
                        setState(() {
                          isloding = false;
                        });
                        Navigator.pushNamed(
                          context,
                          Chatpage.id,
                          arguments: email,
                        );
                      } on FirebaseAuthException catch (e) {
                        // إيقاف التحميل عند الخطأ
                        setState(() {
                          isloding = false;
                        });
                        if (e.code == 'user-not-found') {
                          ShowSnakBar(context, 'user-not-found');
                        } else if (e.code == 'wrong-password') {
                          ShowSnakBar(context, 'wrong-password');
                        } else {
                          ShowSnakBar(context, e.message ?? "Error");
                        }
                      } catch (e) {
                        setState(() {
                          isloding = false;
                        });
                        ShowSnakBar(context, "something went wrong");
                      }
                    }
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Dont have eny account /",
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, Registerpage.id);
                      },
                      child: const Text(
                        " REGISTER",
                        style: TextStyle(color: Color(0xffC7EDE6)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 75),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void ShowSnakBar(BuildContext context, String massege) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(massege)));
  }

  Future<void> loginUser(FirebaseAuth auth) async {
    await auth.signInWithEmailAndPassword(email: email!, password: password!);
  }
}
