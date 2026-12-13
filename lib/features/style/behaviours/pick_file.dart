import 'dart:async';

import 'package:behaviour/behaviour.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

class PickFile extends BehaviourWithoutInput<Uint8List?> {
  PickFile({
    super.monitor,
  });

  @override
  Future<Uint8List?> action(BehaviourTrack? track) async {
    final file = await FilePicker.pickFile();
    return await file?.readAsBytes();
  }
}
