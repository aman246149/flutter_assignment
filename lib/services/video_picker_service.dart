import 'package:image_picker/image_picker.dart';

class VideoPickerService {
  static Future<String?> pickVideo() async {
    final ImagePicker picker = ImagePicker();
    final XFile? video = await picker.pickVideo(source: ImageSource.gallery);
    if (video == null) {
      return null;
    }
    return video.path;
  }
}
