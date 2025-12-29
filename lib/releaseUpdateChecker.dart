import 'package:shorebird_code_push/shorebird_code_push.dart';

class Checker {
  final ShorebirdUpdater shorebirdCodePush = ShorebirdUpdater();
  Future<bool> isUpdateAvailable() async {
    final status = await shorebirdCodePush.checkForUpdate();
    return status == UpdateStatus.outdated;
  }

  Future<void> downloadUpdate() async {
    await shorebirdCodePush.update();
  }
}
