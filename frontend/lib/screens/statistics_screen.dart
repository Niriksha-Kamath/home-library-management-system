import 'package:flutter/material.dart';
import '../services/api_service.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() =>
      _StatisticsScreenState();
}

class _StatisticsScreenState
    extends State<StatisticsScreen> {

  Map<String, dynamic> stats = {};

  @override
  void initState() {
    super.initState();
    loadStatistics();
  }

  Future<void> loadStatistics() async {
    stats = await ApiService().getStatistics();
    setState(() {});
  }

  Widget statCard(
      String title,
      String value,
      IconData icon) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Icon(
          icon,
          size: 40,
        ),
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    if (stats.isEmpty) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Statistics"),
      ),

      body: Column(
        children: [

          statCard(
            "Total Books",
            stats["total_books"].toString(),
            Icons.library_books,
          ),

          statCard(
            "Available Books",
            stats["available_books"].toString(),
            Icons.check_circle,
          ),

          statCard(
            "Borrowed Books",
            stats["borrowed_books"].toString(),
            Icons.book,
          ),
        ],
      ),
    );
  }
}
