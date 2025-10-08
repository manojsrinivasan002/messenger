import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  // get instance of firestore
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // get users stream
  Stream<List<Map<String, dynamic>>> getUsersStream() {
    return _firestore.collection("users").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final user = doc.data();
        return user;
      }).toList();
    });
  }

  // // send message
  Future<void> sendMessage(String receiverId, String message) async {
    // get current user info
    final currentUserID = _auth.currentUser!.uid;
    final currentUserEmail = _auth.currentUser!.email;
    final Timestamp timestamp = Timestamp.now();

    // create new message
    Map<String, dynamic> messageData = {
      "senderID": currentUserID,
      "senderEmail": currentUserEmail,
      "receiverID": receiverId,
      "message": message,
      "timestamp": timestamp,
    };

    // create unique chat room id for two users
    List<String> ids = [currentUserID, receiverId];
    ids.sort();
    String chatRoomID = ids.join("_");

    // add new message to chat room
    await _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .add(messageData);
  }

  // get messages Stream
  Stream<QuerySnapshot> getMessages(String userID, otherUserID) {
    List<String> ids = [userID, otherUserID];
    ids.sort();
    String chatRoomID = ids.join("_");
    return _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .orderBy("timestamp", descending: false)
        .snapshots();
  }

  // get last message
  Stream<Map<String, dynamic>?> getLastMessageStream(String otherUserID) {
    final currentUserID = _auth.currentUser!.uid;
    List<String> ids = [currentUserID, otherUserID];
    ids.sort();
    String chatRoomID = ids.join("_");

    return _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .orderBy("timestamp", descending: true)
        .limit(1)
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isNotEmpty) {
            final lastMessage = snapshot.docs.first.data();
            return {
              'message': lastMessage['message'],
              'timestamp': lastMessage['timestamp'],
              'senderID': lastMessage['senderID'],
            };
          }
          return null;
        });
  }
}
