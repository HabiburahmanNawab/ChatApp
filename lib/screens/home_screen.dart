import 'package:chatapp/models/custom_user.dart';
import 'package:chatapp/screens/chat_screen.dart';
import 'package:chatapp/screens/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final user = FirebaseAuth.instance.currentUser!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF334155),
        elevation: 1,
        title: Text('Chatting App', style: TextStyle(color: Colors.white, fontFamily: "Roboto"),),
        centerTitle: true,


        actions: [
          PopupMenuButton(
            iconColor: Colors.white,
              itemBuilder: (context) =>[
                PopupMenuItem(
                  onTap: ()async{
                    await FirebaseAuth.instance.signOut();
                    Navigator.of(context).push(MaterialPageRoute(builder: (context){
                      return LoginScreen();
                    }));
                  },
                    child: Text('Logout')),
              ],

          ),
        ],
      ),
      body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('users').snapshots(),
          builder: (context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            if(snapshot.hasData && snapshot.data != null){
                     // get all users from database........................
              final data = snapshot.data!.docs;

              List<CustomUser> users = [];

              for(var doc in data){
                CustomUser user = CustomUser.fromMap(doc.data());
                users.add(user);
              }
              return ListView(
                padding: EdgeInsets.all(5.0),
                  children: users.map((e){
                    // not showing logged in user....................
                    if(e.id == user.uid){
                      return SizedBox();
                    }
                    //.........................................
                    return Card(
                      child: ListTile(
                        tileColor: const Color(0xFFE0E7FF),
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (context){

                            return ChatScreen(show: e);
                          }));
                        },
                        title: Text(e.name),
                        subtitle: Text(e.email),
                      ),
                    );
                  }).toList(),
                );
            }
            return SizedBox(height: 10,);
          }

      ),
    );
  }
}
