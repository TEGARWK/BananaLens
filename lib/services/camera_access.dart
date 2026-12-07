import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:permission_handler/permission_handler.dart';

/// Camera permission state as seen by the UI.
enum CameraAccessStatus { granted, denied, permanentlyDenied }

/// Camera permission handling, wrapped so UI and tests avoid the plugin.
abstract class CameraAccess {
  /// Current state without prompting.
  Future<CameraAccessStatus> status();

  /// Shows the system prompt when allowed and returns the new state.
  Future<CameraAccessStatus> request();

  /// Opens the app settings page (used when permanently denied).
  Future<void> openSettings();
}

/// Picks an existing photo from the gallery.
abstract class PhotoSource {
  /// Returns the image path, or null if the user cancelled.
  Future<String?> pickFromGallery();
}

class PermissionHandlerCameraAccess implements CameraAccess {
  @override
  Future<CameraAccessStatus> status() async =>
      _map(await Permission.camera.status);

  @override
  Future<CameraAccessStatus> request() async =>
      _map(await Permission.camera.request());

  @override
  Future<void> openSettings() async {
    await openAppSettings();
  }

  CameraAccessStatus _map(PermissionStatus status) {
    if (status.isGranted || status.isLimited) {
      return CameraAccessStatus.granted;
    }
    if (status.isPermanentlyDenied || status.isRestricted) {
      return CameraAccessStatus.permanentlyDenied;
    }
    return CameraAccessStatus.denied;
  }
}

class ImagePickerPhotoSource implements PhotoSource {
  ImagePickerPhotoSource({ImagePicker? picker, this.jpegOrPngOnly = false})
    : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;
  final bool jpegOrPngOnly;

  @override
  Future<String?> pickFromGallery() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null && jpegOrPngOnly) validateDesktopImagePath(file.path);
    return file?.path;
  }

  /// Windows picks files by path, including paths with spaces or Unicode.
  static void validateDesktopImagePath(String path) {
    const supported = {'.jpg', '.jpeg', '.png'};
    if (!supported.contains(p.extension(path).toLowerCase())) {
      throw const FormatException(AppStrings.windowsImageFormatError);
    }
  }
}
