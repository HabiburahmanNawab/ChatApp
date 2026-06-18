import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class MessageModel{

  late  String id, text, senderid, receverid, userid;
  late DateTime time;

  MessageModel({
    required this.id,
    required this.text,
    required this.senderid,
    required this.receverid,
    required this.userid,
    required this.time
});

  factory MessageModel.fromMap(Map<String, dynamic> map) {

    DateTime messageTime;

    if (map['time'] is Timestamp) {
      messageTime = (map['time'] as Timestamp).toDate();
    } else if (map['time'] is String) {
      messageTime = DateTime.parse(map['time']);
    } else {
      messageTime = DateTime.now();
    }
    return MessageModel(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      senderid: map['senderid'] ?? '',
      receverid: map['receverid'] ?? '',
      userid: map['userid'] ?? '',
      time: messageTime,
    );
  }

  Map<String, dynamic> toMap() => {

   'id': id,
    'text':text,
    'senderid': senderid,
    'receverid': receverid,
    'userid': userid,
    'time': time.toString(),
  };

}