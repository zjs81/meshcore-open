import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ChatTextScaleService> _serviceWith(Object stored) async {
  SharedPreferences.setMockInitialValues({'chat_text_scale': stored});
  PrefsManager.reset();
  await PrefsManager.initialize();
  addTearDown(PrefsManager.reset);
  final service = ChatTextScaleService();
  addTearDown(service.dispose);
  await service.initialize();
  return service;
}

void main() {
  test('reads a saved scale', () async {
    final service = await _serviceWith(1.4);

    expect(service.scale, 1.4);
  });

  test('reads a scale that was saved as an int', () async {
    final service = await _serviceWith(1);

    expect(service.scale, 1.0);
  });
}
