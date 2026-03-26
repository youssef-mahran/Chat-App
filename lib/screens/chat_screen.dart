import 'package:chat_app/models/message.dart';
import 'package:chat_app/services/chat_service.dart';
import 'package:chat_app/widgets/chat_bubble.dart';
import 'package:chat_app/widgets/constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  static const String id = 'ChatScreen';
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController controller = ScrollController();
  final TextEditingController messageController = TextEditingController();

  final ChatService chatService = ChatService();

  @override
  void dispose() {
    controller.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    String email = args['email'];

    return StreamBuilder<QuerySnapshot>(
      stream: chatService.getMessages(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> messagesList = [];

          for (var doc in snapshot.data!.docs) {
            messagesList.add(
              Message.fromJson(doc.data() as Map<String, dynamic>),
            );
          }

          return Scaffold(
            appBar: AppBar(
              backgroundColor: kPrimaryColor,
              title: const Text('Chat App'),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: controller,
                    itemCount: messagesList.length,
                    itemBuilder: (context, index) {
                      return ChatBubble(
                        text: messagesList[index].message,
                        message: messagesList[index],
                        isMe: messagesList[index].id == email,
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: messageController,
                    onSubmitted: (value) async {
                      await sendMessage(value, email);
                    },
                    decoration: InputDecoration(
                      hintText: 'Type your message',
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () async {
                          await sendMessage(messageController.text, email);
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }

  Future<void> sendMessage(String value, String email) async {
    if (value.trim().isNotEmpty) {
      await chatService.sendMessage(value, email);

      messageController.clear();

      controller.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }
}
