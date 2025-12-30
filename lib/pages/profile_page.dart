import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 40),
            CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFF6A5AE0).withOpacity(0.2),
              child: Icon(Icons.person, size: 60, color: Color(0xFF6A5AE0)),
            ),
            SizedBox(height: 20),
            Text('Hani Nadia Hendra',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('haninadia005@gmail.com'),
            SizedBox(height: 6),
            Text('NIM: 707012400104'),
          ],
        ),
      ),
    );
  }
}
