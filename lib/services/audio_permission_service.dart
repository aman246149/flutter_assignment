import 'package:permission_handler/permission_handler.dart';

class AudioPermissionService {
  static Future<bool> isAudioPermissionGranted() async {
    try {
      var status = await Permission.microphone.status;
      return status.isGranted;
    } catch (e) {
      throw Exception("Error checking audio permission: $e");
    }
  }

  static Future<bool> requestAudioPermission() async {
    try {
      var status = await Permission.microphone.request();
      return status.isGranted;
    } catch (e) {
      throw Exception("Error requesting audio permission: $e");
    }
  }
}
