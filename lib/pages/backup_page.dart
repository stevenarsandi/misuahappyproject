import 'package:flutter/material.dart';
import '../services/backup_service.dart';

class BackupPage extends StatelessWidget {
  const BackupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backup Data')),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.backup),
          label: const Text('Backup Sekarang'),
          onPressed: () async {
            final path = await BackupService.backupNow();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Backup tersimpan di:\n$path')),
            );
          },
        ),
      ),
    );
  }
}