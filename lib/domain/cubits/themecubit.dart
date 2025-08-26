import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'themestates.dart';

class ThemeCubit extends Cubit<ThemeStates> {
  final GetStorage _box = GetStorage();

  ThemeCubit() : super(LightThemeStates()) {

    final isDark = _box.read('isDarkMode') ?? false;
    emit(isDark ? DarkThemeStates() : LightThemeStates());
  }

  void toggletheme() {
    if (state is LightThemeStates) {
      _box.write('isDarkMode', true);
      emit(DarkThemeStates());
    } else {
      _box.write('isDarkMode', false);
      emit(LightThemeStates());
    }
  }
}
