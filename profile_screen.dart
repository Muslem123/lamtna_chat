import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/default_avatar.png'),
            ),
            SizedBox(height: 10),
            Text('اسم المستخدم', style: TextStyle(fontSize: 20)),
            SizedBox(height: 5),
            Text('الحالة: متصل'),
          ],
        ),
      ),
    );
  }
}