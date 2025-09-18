import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presenter/providers/chat_provider.dart';
import 'package:yes_no_app/presenter/widgets/chat/her_messge_bubble.dart';
import 'package:yes_no_app/presenter/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presenter/widgets/share/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
                'https://upload.wikimedia.org/wikipedia/commons/7/77/Joel_Osteen_Preaching_%28cropped%29.jpg'),
          ),
        ),
        title: const Text('Joel osteen'),
        centerTitle: false,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
                child: ListView.builder(
              controller: chatProvider.chatScrollController,
              itemCount: chatProvider.messageList.length,
              itemBuilder: (context, index) {
                final message = chatProvider.messageList[index];
                return (message.fromWho == FromWho.hers)
                    ? HerMessageBubble(message: message)
                    : MyMessagesBubble(message: message);
              },
            )),
            MessageFieldBox(onValue: (value) => chatProvider.sendMessge(value))
          ],
        ),
      ),
    );
  }
}
