import 'package:flutter/material.dart';
import '../data/dummy_notes.dart';
import '../widgets/full_width_note_tile.dart';
import '../widgets/grouped_note_container.dart';
import 'note_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> notes = dummyNotes;

  String searchQuery = '';

  Map<String, List<Map<String, dynamic>>> groupNotesBySection(
    List<Map<String, dynamic>> notesList,
  ) {
    final now = DateTime.now();
    final currentYear = now.year;

    final filtered = notesList
        .where(
          (note) =>
              note['title'].toLowerCase().contains(searchQuery.toLowerCase()) ||
              note['subtitle'].toLowerCase().contains(
                searchQuery.toLowerCase(),
              ),
        )
        .map((note) => {...note, 'dateObj': DateTime.parse(note['date'])})
        .toList();

    filtered.sort(
      (a, b) => (b['dateObj'] as DateTime).compareTo(a['dateObj'] as DateTime),
    );

    final grouped = <String, List<Map<String, dynamic>>>{};

    for (var note in filtered) {
      final date = note['dateObj'] as DateTime;
      String key = date.year == currentYear
          ? _monthName(date.month)
          : date.year.toString();

      grouped.putIfAbsent(key, () => []).add(note);
    }

    return grouped;
  }

  static String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }

  static String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final groupedNotes = groupNotesBySection(notes);

    final totalFilteredCount = groupedNotes.values.fold<int>(
      0,
      (sum, list) => sum + list.length,
    );

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 50,
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 10,
                    ),
                    hintText: 'Search notes...',
                    prefixIcon: Icon(
                      Icons.search,
                      size: 24,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xff292929) : Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: groupedNotes.entries.map((entry) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          entry.value.length == 1
                              ? FullWidthNoteTile(
                                  note: entry.value.first,
                                  date: entry.value.first['dateObj'],
                                  isDark: isDark,
                                  formattedDate: _formatDate(
                                    entry.value.first['dateObj'],
                                  ),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => NoteDetailsPage(
                                          note: entry.value.first,
                                          isDark: isDark,
                                          formattedDate: _formatDate(
                                            entry.value.first['dateObj'],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                )
                              : GroupedNoteContainer(
                                  notes: entry.value,
                                  isDark: isDark,
                                  formatDate: _formatDate,
                                  onNoteTap: (note, formattedDate) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => NoteDetailsPage(
                                          note: note,
                                          formattedDate: formattedDate,
                                          isDark: isDark,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 40),
              Expanded(
                child: Center(
                  child: Text(
                    '$totalFilteredCount Notes',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Add Note tapped')),
                  );
                },
                child: const Icon(Icons.add_box, size: 28),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
