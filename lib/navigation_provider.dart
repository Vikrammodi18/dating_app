import 'package:dating_app/navigation_screen_enum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final navigationProvider = StateNotifierProvider((ref) => NavigationNotifier());

class NavigationNotifier extends StateNotifier<NavigationScreenEnum> {
  NavigationNotifier() : super(NavigationScreenEnum.homeScreen);

  void setScreen(NavigationScreenEnum screen) {
    state = screen;
  }
}
