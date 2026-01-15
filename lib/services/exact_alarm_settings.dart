import 'dart:io';
import 'package:android_intent_plus/android_intent.dart';

Future<void> openExactAlarmSettings() async {
  if (!Platform.isAndroid) return;

  const intent = AndroidIntent(
    action: 'android.settings.REQUEST_SCHEDULE_EXACT_ALARM',
  );

  await intent.launch();
}
