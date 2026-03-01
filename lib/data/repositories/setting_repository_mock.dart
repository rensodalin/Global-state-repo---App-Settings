import 'package:w5/model/settings/app_settings.dart'; 
import './setting_repository.dart';

class SettingsRepositoryMock implements SettingsRepository {
  AppSettings _appSettings = AppSettings(themeColor: ThemeColor.blue);
  
  @override
  Future<AppSettings> load() async {
    return _appSettings;
  }
  @override
  Future<void> save(AppSettings settings) async {
    _appSettings = settings;
  }
}
