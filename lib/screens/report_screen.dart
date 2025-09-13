import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Generation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Placeholder Report Data'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Export to CSV
              },
              child: const Text('Export to CSV'),
            ),
            ElevatedButton(
              onPressed: () {
                // Export to PDF
              },
              child: const Text('Export to PDF'),
            ),
          ],
        ),
      ),
    );
  }
}
