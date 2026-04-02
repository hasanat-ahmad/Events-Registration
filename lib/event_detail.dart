import 'package:events_registartion/register_user.dart';
import 'package:flutter/material.dart';

class EventDetail extends StatelessWidget {
  final String title;
  final String subtitle;
  final String detail;

  const EventDetail({
    super.key,
    required this.title,
    required this.subtitle,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(subtitle, style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text(detail),
            SizedBox(height: 50),
            Center(child: FilledButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=> RegisterUser()));}, child: Text("Register for the event")))
          ],
        ),
      ),
    );
  }
}
