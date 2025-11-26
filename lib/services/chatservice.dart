import 'package:chat_app/demo_model/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Chatservice extends ChangeNotifier {
  //get instance of auth and firebase
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  // send msg
  Future<void> sendMessage(String receiverId, String message) async {
    //get current user infom
    final String currentUserId = _firebaseAuth.currentUser!.uid;
    final String currentUserEmail = _firebaseAuth.currentUser!.email.toString();
    final Timestamp timestamp = Timestamp.now();

    // create a new msg
    Message newMessage = Message(
      message: message,
      receiverId: receiverId,
      senderEmail: currentUserEmail,
      senderId: currentUserId,
      timestamp: timestamp,
    );

    //construct chat room id from current user id , receiver id  , need to sort as List
    List<String> ids = [currentUserId, receiverId];
    ids.sort(); // chat room  id should be same for any two pairs
    String chatRoomId = ids.join(
      "_",
    ); //combine ids into a single string to use as a chat roomId

    // neew msg to db
    await _fireStore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .add(newMessage.toMap());
  }

  // get msg
  Stream<QuerySnapshot> getMessages(String userId, String otheruserId) {
    //construct chat room id from user ids (sort to ensure it matches the id,when sendin)
    List<String> ids = [userId, otheruserId];
    ids.sort();
    String chatRoomId = ids.join("_");
    return _fireStore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }
}
