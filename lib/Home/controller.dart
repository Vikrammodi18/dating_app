import 'package:dating_app/Home/match_tab.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final matchTabProvider = StateNotifierProvider<MatchTabNotifier, MatchTab>(
  (ref) => MatchTabNotifier(),
);

class MatchTabNotifier extends StateNotifier<MatchTab> {
  MatchTabNotifier() : super(MatchTab.nearYou);
  void setTab(MatchTab tab) {
    state = tab;
  }
}
