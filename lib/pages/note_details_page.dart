import 'package:flutter/material.dart';

class NoteDetailsPage extends StatelessWidget {
  final Map<String, dynamic> note;
  final String formattedDate;
  final bool isDark;

  const NoteDetailsPage({
    super.key,
    required this.note,
    required this.formattedDate,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? Colors.black : Colors.white,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
        title: Text(
          note['title'] ?? '',
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
        ),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Date: $formattedDate',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 12),
            Text(
              note['subtitle']?.toString().trim().isNotEmpty == true
                  ? note['subtitle']
                  : 'No additional text',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            if (note['image'] != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(note['image']),
              ),
          ],
        ),
      ),
    );
  }
}
