import 'package:chatapp/model/massege-model.dart';
import 'package:chatapp/pages/constans.dart';
import 'package:chatapp/widgets/chatbuble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Chatpage extends StatefulWidget {
  Chatpage({super.key});
  static String id = "chatpage";

  @override
  State<Chatpage> createState() => _ChatpageState();
}

class _ChatpageState extends State<Chatpage> {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;

  CollectionReference massage =
      FirebaseFirestore.instance.collection('massages');

  TextEditingController controller = TextEditingController();
  final ScrollController _Controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    final user = auth.currentUser;
    final email = user?.email;

    if (email == null) {
      return Scaffold(
        backgroundColor: Color(0XFF0F172A),
        appBar: AppBar(
          title: Text("Chat"),
          backgroundColor: kprimercolor,
        ),
        body: Center(
          child: Text(
            "Error: User not logged in",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Color(0XFF0F172A),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/scholar.png', height: 65, width: 65),
            SizedBox(width: 8),
            Text(
              "Chat",
              style: TextStyle(
                color: Colors.white,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: kprimercolor,
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: massage.orderBy(kCreatedAT, descending: true).snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(child: Text("No messages yet...", style: TextStyle(color: Colors.white)));
                }

                List<Massage> massagelist = snapshot.data!.docs
                    .map((doc) => Massage.formjeson(doc))
                    .toList();

                // Scroll تلقائي لأي رسالة جديدة
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (_Controller.hasClients) {
                    _Controller.animateTo(
                      0,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  }
                });

                return ListView.builder(
                  reverse: true,
                  controller: _Controller,
                  itemCount: massagelist.length,
                  itemBuilder: (context, index) {
                    return massagelist[index].id == email
                        ? Chatbuble(massge: massagelist[index])
                        : Chatfrindbuble(massge: massagelist[index]);
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              controller: controller,
              decoration: InputDecoration(
                hintText: "Send Message",
                hintStyle: TextStyle(color: Colors.white54),
                suffixIcon: IconButton(
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      massage.add({
                        'massage': controller.text.trim(),
                        kCreatedAT: DateTime.now(),
                        'iD': email,
                      });
                      controller.clear();
                    }
                  },
                  icon: Icon(Icons.send, color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}