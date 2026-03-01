import 'package:provider/provider.dart';
import 'package:nested/nested.dart';

import 'data/repositories/setting_repository_mock.dart';
import 'main_common.dart';
import 'data/repositories/songs/song_repository.dart';
import 'data/repositories/songs/song_repository_mock.dart';
import 'ui/states/player_state.dart';
import 'ui/states/settings_state.dart';

SettingsRepositoryMock settingsRepositoryMock = SettingsRepositoryMock();

List<SingleChildWidget> get devProviders {
  return [
    // 1 - Inject the song repository
    Provider<SongRepository>(create: (_) => SongRepositoryMock()),

    // 2 - Inject the player state
    ChangeNotifierProvider<PlayerState>(create: (_) => PlayerState()),

    // 3 - Inject the app settings state
    ChangeNotifierProvider<AppSettingsState>(
      create: (_) {
        AppSettingsState appSettingsState = AppSettingsState(
          settingsRepository: settingsRepositoryMock, 
        );
        appSettingsState.init();
        return appSettingsState;
      },
    ),
  ];
}

void main() {
  mainCommon(devProviders);
}

