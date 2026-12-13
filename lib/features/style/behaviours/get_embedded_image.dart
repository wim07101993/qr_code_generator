import 'dart:async';
import 'dart:io';

import 'package:behaviour/behaviour.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_code_generator/features/style/behaviours/get_embedded_image_file_path.dart';
import 'package:qr_code_generator/shared/shared_preferences/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GetEmbeddedImage extends BehaviourWithoutInput<ImageProvider?> {
  GetEmbeddedImage({
    super.monitor,
    required this.sharedPreferences,
  });

  final SharedPreferences sharedPreferences;

  @override
  FutureOr<ImageProvider?> action(BehaviourTrack? track) {
    if (kIsWeb) {
      return sharedPreferences.embeddedImage;
    }
    return getFile();
  }

  Future<ImageProvider?> getFile() async {
    final file = File(await getEmbeddedImageFilePath());
    return !await file.exists() ? null : FileImage(file);
  }
}
