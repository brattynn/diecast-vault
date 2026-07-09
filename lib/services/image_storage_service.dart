import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/id_generator.dart';

/// Copies picked images into the app's own documents directory so they
/// survive independently of wherever the user originally picked them from
/// (camera roll, Downloads, etc.), and cleans them up on delete.
///
/// Photos are stored under `{appDocuments}/images/{vehicleId}/{uuid}.jpg` —
/// only the resulting path is ever persisted in the database.
class ImageStorageService {
  Future<String> storeImage({
    required String vehicleId,
    required String sourcePath,
  }) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final vehicleDir = Directory(
      p.join(docsDir.path, AppConstants.imagesDirName, vehicleId),
    );
    if (!await vehicleDir.exists()) {
      await vehicleDir.create(recursive: true);
    }

    final extension = p.extension(sourcePath).isEmpty
        ? '.jpg'
        : p.extension(sourcePath);
    final destPath = p.join(vehicleDir.path, '${generateId()}$extension');

    await File(sourcePath).copy(destPath);
    return destPath;
  }

  Future<void> deleteImage(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
