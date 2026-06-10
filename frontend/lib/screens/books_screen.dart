import 'package:flutter/material.dart';
import '../services/api_service.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  List books = [];
  final TextEditingController searchController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {
    try {
      books = await ApiService().getBooks();
      setState(() {});
    } catch (e) {
      print("Error loading books: $e");
    }
  }

  Future<void> searchBooks() async {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      await loadBooks();
      return;
    }

    try {
      books = await ApiService().searchBooks(query);
      setState(() {});
    } catch (e) {
      print("Search error: $e");
    }
  }

  Future<void> deleteBook(int id) async {
    try {
      await ApiService().deleteBook(id);
      await loadBooks();
    } catch (e) {
      print("Delete error: $e");
    }
  }

  Future<void> borrowBook(int id) async {
    try {
      await ApiService().borrowBook(id);
      await loadBooks();
    } catch (e) {
      print("Borrow error: $e");
    }
  }

  Future<void> returnBook(int id) async {
    try {
      await ApiService().returnBook(id);
      await loadBooks();
    } catch (e) {
      print("Return error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Library Books"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadBooks,
          ),
        ],
      ),

      body: Column(
        children: [

          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search book by title",
                prefixIcon: const Icon(Icons.search),

                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: searchBooks,
                ),

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          // BOOK LIST
          Expanded(
            child: books.isEmpty
                ? const Center(
                    child: Text("No books found"),
                  )
                : ListView.builder(
                    itemCount: books.length,
                    itemBuilder: (context, index) {

                      final book = books[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        child: ListTile(
                          title: Text(
                            book['title'].toString(),
                          ),

                          subtitle: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              Text(
                                "Author: ${book['author']}",
                              ),

                              Text(
                                "Status: ${book['status']}",
                                style: TextStyle(
                                  color: book['status'] ==
                                          "Available"
                                      ? Colors.green
                                      : Colors.orange,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          trailing: Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [

                              // BORROW / RETURN
                              ElevatedButton(
                                onPressed: () async {

                                  if (book['status'] ==
                                      "Available") {
                                    await borrowBook(
                                      book['id'],
                                    );
                                  } else {
                                    await returnBook(
                                      book['id'],
                                    );
                                  }
                                },

                                child: Text(
                                  book['status'] ==
                                          "Available"
                                      ? "Borrow"
                                      : "Return",
                                ),
                              ),

                              const SizedBox(
                                width: 8,
                              ),

                              // DELETE
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),

                                onPressed: () {
                                  deleteBook(
                                    book['id'],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
