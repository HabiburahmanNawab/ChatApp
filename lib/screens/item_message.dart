import 'package:chatapp/models/message_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
class ItemMessage extends StatefulWidget {

  final MessageModel message;

  const ItemMessage({super.key, required this.message});

  @override
  State<ItemMessage> createState() => _ItemMessageState();
}

class _ItemMessageState extends State<ItemMessage> {

  final user = FirebaseAuth.instance.currentUser!;

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: user.uid == widget.message.senderid? MainAxisAlignment.end:
      MainAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(15),
          margin: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: user.uid == widget.message.senderid? Colors.blue.shade200:
            Colors.black12,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(widget.message.text),
              SizedBox(height: 5,),
              Text(DateFormat('dd MMM yyyy hh:mm a').format(widget.message.time), style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
