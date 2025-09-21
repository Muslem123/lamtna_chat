import 'package:flutter/material.dart';

class ParticipantTile extends StatelessWidget {
  final String name;
  const ParticipantTile({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundImage: AssetImage('assets/default_avatar.png'),
      ),
      title: Text(name),
    );
  }
}