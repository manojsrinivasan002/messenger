import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:messenger/core/service/firebase/auth%20service/auth_service.dart';
import 'package:messenger/core/service/firebase/chat%20service/chat_service.dart';
import 'package:messenger/core/utility/app_radius.dart';
import 'package:messenger/core/utility/app_spacing.dart';
import 'package:messenger/features/chat/widgets/my_search_field.dart';

class ChatScreen extends StatefulWidget {
  final String receiverName;
  final String receiverID;
  const ChatScreen({super.key, required this.receiverName, required this.receiverID});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _chatFieldCont = TextEditingController();
  final FocusNode _chatFn = FocusNode();

  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _chatFieldCont.dispose();
    _chatFn.dispose();
    super.dispose();
  }

  Future<void> sendMessage() async {
    if (_chatFieldCont.text.isNotEmpty) {
      await _chatService.sendMessage(widget.receiverID, _chatFieldCont.text);
      _chatFieldCont.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final color = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.receiverName, style: text.titleMedium),
        backgroundColor: color.surfaceContainer,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
          child: Column(
            children: [
              // display all messages
              Expanded(child: _buildChatList()),

              // user input field
              _buildUserInput(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatList() {
    final senderID = _authService.getCurrentUser()!.uid;
    return StreamBuilder(
      stream: _chatService.getMessages(senderID, widget.receiverID),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: Text("Loading"));
        } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text("Start to chat"));
        }
        return ListView(
          children: snapshot.data!.docs.map((doc) => _buildMessageItem(doc)).toList(),
        );
      },
    );
  }

  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    bool isCurrentUser = data["senderID"] == _authService.getCurrentUser()!.uid;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      alignment: isCurrentUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
        decoration: BoxDecoration(
          color: isCurrentUser
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        child: Text(
          data["message"],
          style: TextStyle(
            color: isCurrentUser
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildUserInput() {
    return Row(
      children: [
        Expanded(
          child: MySearchField(
            controller: _chatFieldCont,
            focusNode: _chatFn,
            onTapOutside: (p0) {
              _chatFn.unfocus();
            },
          ),
        ),
        IconButton(onPressed: sendMessage, icon: Icon(Icons.send)),
      ],
    );
  }
}
