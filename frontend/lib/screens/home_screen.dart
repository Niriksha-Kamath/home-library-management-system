import 'package:flutter/material.dart';
import 'books_screen.dart';
import 'add_book_screen.dart';
import 'statistics_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Library"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 📚 VIEW BOOKS
            ElevatedButton.icon(
              icon: const Icon(Icons.book),
              label: const Text("View Books"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BooksScreen()),
                );
              },
            ),

            const SizedBox(height: 20),

            // ➕ ADD BOOK
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Add Book"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AddBookScreen()),
                );
              },
            ),

            const SizedBox(height: 20),

            // 📊 STATISTICS (placeholder)
            ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const StatisticsScreen(),
      ),
    );
  },
  child: const Text("Statistics"),
),
          ],
        ),
      ),
    );
  }
}
