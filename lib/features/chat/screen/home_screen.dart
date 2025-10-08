import 'package:flutter/material.dart';
import 'package:messenger/core/service/firebase/auth%20service/auth_service.dart';
import 'package:messenger/core/service/firebase/chat%20service/chat_service.dart';
import 'package:messenger/features/chat/screen/chat_screen.dart';
import 'package:messenger/features/chat/widgets/user_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Chats",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _authService.signOut();
              });
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: _buildUserList(),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService.getUsersStream(),
      builder: (context, snapshot) {
        // error
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
          // loading
        } else if (snapshot.connectionState == ConnectionState.waiting) {
          return Text("Loading...");
          // data
        } else {
          return ListView(
            children: snapshot.data!
                .map<Widget>((userData) => _buildUserListItem(userData, context))
                .toList(),
          );
        }
      },
    );
  }

  Widget _buildUserListItem(Map<String, dynamic> userData, BuildContext context) {
    if (userData['email'] != _authService.getCurrentUser()!.email) {
      final String displayName =
          userData["displayName"] ?? userData["email"]?.split('@')[0] ?? 'Unknown User';
      return StreamBuilder<Map<String, dynamic>?>(
        stream: _chatService.getLastMessageStream(userData["uid"]),
        builder: (context, lastMessageSnapshot) {
          final lastMessageData = lastMessageSnapshot.data;

          return UserTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ChatScreen(receiverName: displayName, receiverID: userData["uid"]),
                ),
              );
            },
            text: displayName,
            lastMessage: lastMessageData?['message'],
            timestamp: lastMessageData?['timestamp'],
          );
        },
      );
    } else {
      return Container();
    }
  }
}
