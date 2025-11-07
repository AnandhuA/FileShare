import 'dart:developer';
import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class PermissionUtils {
  static Future<bool> requestStoragePermission() async {
    if (!Platform.isAndroid) {
      return true; // Skip for iOS/web
    }

    final sdkInt = await _getAndroidSdkInt();

    if (sdkInt >= 33) {
      // Android 13+ → use media-specific permissions
      final photos = await Permission.photos.request();
      final videos = await Permission.videos.request();
      final audio = await Permission.audio.request();

      log('Photos: $photos, Videos: $videos, Audio: $audio');

      final granted = photos.isGranted || videos.isGranted || audio.isGranted;

      if (granted) {
        log("✅ Media permissions granted (Android 13+).");
        return true;
      } else {
        log("❌ Media permissions denied.");
        return false;
      }
    } else if (sdkInt >= 30) {
      // Android 11–12 → MANAGE_EXTERNAL_STORAGE
      final manage = await Permission.manageExternalStorage.request();
      log("Manage external storage: $manage");
      return manage.isGranted;
    } else {
      // Android 10 and below → normal storage permission
      final storage = await Permission.storage.request();
      log("Storage: $storage");
      return storage.isGranted;
    }
  }

  static Future<int> _getAndroidSdkInt() async {
    try {
      final result = await Process.run('getprop', ['ro.build.version.sdk']);
      return int.tryParse(result.stdout.toString().trim()) ?? 0;
    } catch (_) {
      return 0;
    }
  }
}
