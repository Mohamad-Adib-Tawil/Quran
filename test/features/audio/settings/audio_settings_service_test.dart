import 'package:flutter_test/flutter_test.dart';
import 'package:quran_app/features/audio/presentation/cubit/audio_state.dart';
import 'package:quran_app/features/audio/settings/audio_settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('defaults to repeat off when no preference is saved', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final service = AudioSettingsService(await SharedPreferences.getInstance());

    expect(service.loadRepeat(), RepeatMode.off);
  });

  test('restores a previously saved repeat mode', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'audio.settings.repeat': 0,
    });
    final service = AudioSettingsService(await SharedPreferences.getInstance());

    expect(service.loadRepeat(), RepeatMode.one);
  });

  test('restores repeat next from a previously saved preference', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'audio.settings.repeat': 2,
    });
    final service = AudioSettingsService(await SharedPreferences.getInstance());

    expect(service.loadRepeat(), RepeatMode.next);
  });

  test('restores a repeat mode saved by another service instance', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();
    final writer = AudioSettingsService(prefs);

    await writer.saveRepeat(RepeatMode.next);
    await prefs.reload();

    final reader = AudioSettingsService(prefs);
    expect(reader.loadRepeat(), RepeatMode.next);
  });

  test('saving repeat off replaces a previously saved next mode', () async {
    const repeatKey = 'audio.settings.repeat';
    SharedPreferences.setMockInitialValues(<String, Object>{repeatKey: 2});
    final prefs = await SharedPreferences.getInstance();
    final service = AudioSettingsService(prefs);
    expect(service.loadRepeat(), RepeatMode.next);

    await service.saveRepeat(RepeatMode.off);
    await prefs.reload();

    expect(prefs.getInt(repeatKey), 1);
    expect(AudioSettingsService(prefs).loadRepeat(), RepeatMode.off);
  });
}
