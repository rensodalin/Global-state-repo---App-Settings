import 'package:flutter/widgets.dart';
import 'package:w5/data/repositories/setting_repository.dart';

import '../../model/settings/app_settings.dart';

class AppSettingsState extends ChangeNotifier {
  AppSettings? _appSettings;

  SettingsRepository settingsRepository;

  AppSettingsState({required this.settingsRepository});

  Future<void> init() async {
    // Might be used to load data from repository
    _appSettings = await settingsRepository.load();
    notifyListeners();
  }

  ThemeColor get theme => _appSettings?.themeColor ?? ThemeColor.blue;

  Future<void> changeTheme(ThemeColor themeColor) async {
    if (_appSettings == null) return;
    _appSettings = _appSettings!.copyWith(themeColor: themeColor);
    await settingsRepository.save(_appSettings!);

    notifyListeners();
  }
}
