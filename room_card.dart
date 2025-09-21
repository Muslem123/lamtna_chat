import 'package:flutter/material.dart';

class RoomCard extends StatelessWidget {
  final String roomName;
  const RoomCard({Key? key, required this.roomName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: const Icon(Icons.chat),
        title: Text(roomName),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () {},
      ),
    );
  }
}