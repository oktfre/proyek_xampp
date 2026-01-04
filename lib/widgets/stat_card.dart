import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const StatCard(
      {super.key,
      required this.title,
      this.subtitle = '',
      this.icon = Icons.insert_chart,
      required value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 28),
            SizedBox(height: 8),
            Text(title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            if (subtitle.isNotEmpty) ...[
              SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 12)),
            ]
          ],
        ),
      ),
    );
  }
}
