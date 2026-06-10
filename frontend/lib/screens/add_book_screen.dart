import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final title = TextEditingController();
  final author = TextEditingController();
  final genre = TextEditingController();
  final year = TextEditingController();

  Future<void> addBook() async {
    await ApiService().addBook({
      "title": title.text,
      "author": author.text,
      "genre": genre.text,
      "published_year": int.tryParse(year.text),
    });

    Navigator.pop(context); // go back after adding
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Book")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: "Title"),
            ),

            TextField(
              controller: author,
              decoration: const InputDecoration(labelText: "Author"),
            ),

            TextField(
              controller: genre,
              decoration: const InputDecoration(labelText: "Genre"),
            ),

            TextField(
              controller: year,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Year"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: addBook,
              child: const Text("Add Book"),
            ),
          ],
        ),
      ),
    );
  }
}
