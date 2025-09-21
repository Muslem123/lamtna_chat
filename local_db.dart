import '../models/user.dart';
import '../models/room.dart';
import '../models/message.dart';

class LocalDatabase {
  // قائمة المستخدمين
  List<User> users = [
    User(id: '1', name: 'أحمد', avatarUrl: 'assets/default_avatar.png'),
    User(id: '2', name: 'ليلى', avatarUrl: 'assets/default_avatar.png'),
  ];

  // قائمة الغرف
  List<Room> rooms = [
    Room(id: 'r1', name: 'غرفة عامة', participants: []),
  ];

  // قائمة الرسائل لكل غرفة (المفتاح = roomId)
  Map<String, List<Message>> messages = {};

  // إضافة مستخدم لغرفة
  void addUserToRoom(String roomId, User user) {
    final room = rooms.firstWhere((r) => r.id == roomId);
    if (!room.participants.contains(user)) {
      room.participants.add(user);
    }
  }

  // إضافة رسالة لغرفة
  void addMessage(String roomId, Message message) {
    messages.putIfAbsent(roomId, () => []);
    messages[roomId]!.add(message);
  }

  // جلب جميع الرسائل لغرفة
  List<Message> getMessages(String roomId) {
    return messages[roomId] ?? [];
  }
}