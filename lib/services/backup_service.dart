import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:archive/archive_io.dart';
import 'package:intl/intl.dart';

class BackupService {
  static Future<String> backupNow() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbFile = File('${dir.path}/misua_happy_pos.db');

    if (!dbFile.existsSync()) {
      throw Exception('Database tidak ditemukan');
    }

    final ext = await getExternalStorageDirectory();
    final backupDir =
        Directory('${ext!.path}/MisuaHappyPOS/backup');

    if (!backupDir.existsSync()) {
      backupDir.createSync(recursive: true);
    }

    final name =
        'backup_${DateFormat('yyyy_MM').format(DateTime.now())}.zip';
    final zipPath = '${backupDir.path}/$name';

    final encoder = ZipFileEncoder();
    encoder.create(zipPath);
    encoder.addFile(dbFile);
    encoder.close();

    return zipPath;
  }
}