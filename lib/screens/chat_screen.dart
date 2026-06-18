import 'dart:math';

import 'package:chatapp/models/custom_user.dart';
import 'package:chatapp/models/message_model.dart';
import 'package:chatapp/screens/item_message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {

  final CustomUser show;
  const ChatScreen({super.key, required this.show});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  final msg = TextEditingController();
  final db = FirebaseFirestore.instance.collection('messages');
  final user = FirebaseAuth.instance.currentUser!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(widget.show.name, style: TextStyle(fontFamily: "Roboto"),),
        backgroundColor: const Color(0xFF334155),
        foregroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
              child: StreamBuilder(
                stream: db.where('userid', isEqualTo: widget.show.id).orderBy('time').snapshots(),
                builder: (context, snapshot) {

                  if(snapshot.connectionState == ConnectionState.waiting){
                    return Center(child: CircularProgressIndicator(),);
                  }

                  if(snapshot.hasData && snapshot.data != null){
                    final data = snapshot.data!.docs;
                    List<MessageModel> messages = [];

                    for(var doc in data){
                      MessageModel mm = MessageModel.fromMap(doc.data());
                      messages.add(mm);
                    }
                    return ListView(
                      children: messages.map((e) {
                        return ItemMessage(message: e);
                      }).toList(),
                    );
                  }
                  return SizedBox();
                }
              )
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                    child:
            TextField(
              controller: msg,
              decoration: InputDecoration(
                hintText: 'Your Message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            )
                 ),
                IconButton(onPressed: sendMessage, // method called..........
                    icon: Icon(Icons.send), iconSize: 30, color: Colors.green,),
              ],
            ),
          ),
        ],
      ),
    );
  }
         // method of send Messaage......................................
  void sendMessage()async{
       final id = DateTime.now().millisecondsSinceEpoch.toString();

       MessageModel message = MessageModel(
           id: id,
           text: msg.text,
           senderid: user.uid,
           receverid: widget.show.id,
           userid: user.uid,
           time: DateTime.now(),
       );

       MessageModel messageDup = MessageModel(
         id: id,
         text: msg.text,
         senderid: user.uid,
         receverid: widget.show.id,
         userid: widget.show.id,
         time: DateTime.now(),
       );
    try{

      await db.doc(id).set(message.toMap());
      await db.doc(id.split('').reversed.join()).set(messageDup.toMap());
         msg.clear();
    }on FirebaseException catch(e){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(e.message?? ''),
        ));
    }
  }


}
