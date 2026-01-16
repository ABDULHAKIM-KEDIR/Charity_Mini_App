import 'package:flutter/material.dart';
import '../../core/constants.dart';

class SavedCampaignsScreen extends StatelessWidget {
  const SavedCampaignsScreen({super.key});

  
  final List<Map<String, String>> _saved = const [
    {"title": "Clean Water Initiative", "date": "Dec 1, 2024"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Campaigns')),
      body: _saved.isEmpty
          ? const Center(child: Text('No saved campaigns yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _saved.length,
              itemBuilder: (context, index) {
                final item = _saved[index];
                return Card(
                  child: ListTile(
                    title: Text(item['title'] ?? ''),
                    subtitle: Text(item['date'] ?? ''),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.share,
                        color: AppConstants.primaryColor,
                      ),
                      onPressed: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Share (not implemented)'),
                            ),
                          ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
