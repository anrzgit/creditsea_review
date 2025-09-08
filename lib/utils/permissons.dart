import 'package:permission_handler/permission_handler.dart';

void requestStoragePermission() async {
  await Permission.storage.request();
  // For media, also request Permission.photos etc if needed
}
