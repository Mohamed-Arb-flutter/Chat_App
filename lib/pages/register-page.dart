import 'package:chatapp/helper/snackbar.dart';
import 'package:chatapp/pages/chat-page.dart';
import 'package:chatapp/pages/constans.dart';
import 'package:chatapp/widgets/custom-bouttm-.dart';
import 'package:chatapp/widgets/text-fildwidget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Registerpage extends StatefulWidget {
  const Registerpage({super.key});
  static String id = 'registerpage';

  @override
  State<Registerpage> createState() => _RegisterpageState();
}

class _RegisterpageState extends State<Registerpage> {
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
            key: formkey, // التأكد من استخدام المتغير المعرف بالأعلى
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
                      "REGISTER",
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
                  },
                ),
                const SizedBox(height: 20),
                TextFormfild(
                  Texthint: "Password",
                  onchange: (data) {
                    password = data;
                  },
                ),
                const SizedBox(height: 20),
                Custombouttm(
                  buttom: "REGISTER",
                  ontap: () async {
                    if (formkey.currentState!.validate()) {
                      setState(() {
                        isloding = true;
                      });
                      try {
                        var auth = FirebaseAuth.instance;
                        await registerUser(auth);

                        // --- التعديل المهم هنا ---
                        setState(() {
                          isloding =
                              false; // إيقاف التحميل عند النجاح لتظهر الرسالة
                        });
                        Navigator.pushNamed(context,Chatpage.id);
                        // ------------------------
                      } on FirebaseAuthException catch (e) {
                        setState(() {
                          isloding = false; // إيقاف التحميل عند الخطأ
                        });
                        if (e.code == 'weak-password') {
                          ShowSnakBar(context, 'weak-password');
                        } else if (e.code == 'email-already-in-use') {
                          ShowSnakBar(context, 'email-already-in-use');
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
                      "Already have an account ?",
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        " Login",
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

  Future<void> registerUser(FirebaseAuth auth) async {
    await auth.createUserWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
