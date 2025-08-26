import 'package:flutter/material.dart';

class GroupedNoteContainer extends StatelessWidget {
  final List<Map<String, dynamic>> notes;
  final bool isDark;
  final String Function(DateTime) formatDate;
  final Function(Map<String, dynamic> note, String formattedDate)? onNoteTap;

  const GroupedNoteContainer({
    super.key,
    required this.notes,
    required this.isDark,
    required this.formatDate,
    this.onNoteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff292929) : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: List.generate(notes.length, (index) {
          final note = notes[index];
          final date = note['dateObj'] as DateTime;
          final formattedDate = formatDate(date);
          final hasImage = note['image'] != null;

          return Column(
            children: [
              InkWell(
                onTap: () {
                  if (onNoteTap != null) {
                    onNoteTap!(note, formattedDate);
                  }
                },
                borderRadius: BorderRadius.vertical(
                  top: index == 0 ? const Radius.circular(8) : Radius.zero,
                  bottom: index == notes.length - 1
                      ? const Radius.circular(8)
                      : Radius.zero,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              note['title'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$formattedDate   ${note['subtitle']?.toString().trim().isNotEmpty == true ? note['subtitle'] : 'No additional text'}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (hasImage)
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              note['image'],
                              width: 42,
                              height: 42,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (index != notes.length - 1)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: isDark ? Colors.grey[800] : Colors.grey[300],
                ),
            ],
          );
        }),
      ),
    );
  }
}
