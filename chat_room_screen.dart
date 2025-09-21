import 'package:flutter/material.dart';
import '../widgets/message_bubble.dart';
import '../widgets/room_card.dart';

class ChatRoomScreen extends StatelessWidget {
  const ChatRoomScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('غرفة الدردشة')),
      body: ListView(
        children: const [
          RoomCard(roomName: 'الغرفة 1'),
          RoomCard(roomName: 'الغرفة 2'),
          MessageBubble(sender: 'أحمد', text: 'مرحبا!'),
          MessageBubble(sender: 'ليلى', text: 'أهلاً!'),
        ],
      ),
    );
  }
}