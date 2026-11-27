import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F1F8),
      appBar: AppBar(
        title: const Text('Contact'),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF6C9BCF),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Page name
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.mail, size: 32, color: Color(0xFF6C9BCF)),
                SizedBox(width: 8),
                Text(
                  'Contact Page',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.email, color: Color(0xFF6C9BCF)),
                    title: Text('Email'),
                    subtitle: Text('info@example.com'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone, color: Color(0xFF6C9BCF)),
                    title: Text('Phone'),
                    subtitle: Text('+20 100 000 0000'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.location_on, color: Color(0xFF6C9BCF)),
                    title: Text('Address'),
                    subtitle: Text('Cairo, Egypt'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
