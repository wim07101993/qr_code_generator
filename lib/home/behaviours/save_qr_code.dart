import 'dart:async';

import 'package:behaviour/behaviour.dart';
import 'package:file_picker/file_picker.dart';
import 'package:qr_code_generator/features/style/notifiers/style_settings.dart';
import 'package:qr_code_generator/shared/l10n/localization.dart';

class SaveQrCode extends Behaviour<SaveQrCodeParams, void> {
  SaveQrCode({
    super.monitor,
  });

  @override
  String get description => 'saving qr-code';

  @override
  Future<void> action(SaveQrCodeParams input, BehaviourTrack? track) async {
    final qrImage = await input.qrCode.toImageData(1024);
    if (qrImage == null) {
      return;
    }
    await FilePicker.saveFile(
      dialogTitle: input.translations.saveQrDialogTitle,
      fileName: 'qr-code.png',
      mimeType: 'image/png',
      bytes: qrImage.buffer.asUint8List(),
    );
  }
}

class SaveQrCodeParams {
  const SaveQrCodeParams({
    required this.qrCode,
    required this.translations,
  });

  final QrPainter qrCode;
  final AppLocalizations translations;
}
