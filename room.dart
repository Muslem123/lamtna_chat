import 'user.dart';

class Room {
  final String id;
  final String name;
  final List<User> participants;

  Room({
    required this.id,
    required this.name,
    required this.participants,
  });
}