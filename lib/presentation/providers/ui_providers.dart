import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectedTabController extends StateNotifier<int> {
  SelectedTabController() : super(0);

  void select(int index) {
    if (index == state) return;
    state = index;
  }
}

final selectedTabProvider = StateNotifierProvider<SelectedTabController, int>(
  (ref) => SelectedTabController(),
);

class ExploredCountController extends StateNotifier<Set<String>> {
  ExploredCountController() : super(<String>{});

  void markExplored(String id) {
    if (state.contains(id)) return;
    state = Set<String>.of(state)..add(id);
  }
}

final exploredSpotsProvider =
    StateNotifierProvider<ExploredCountController, Set<String>>(
      (ref) => ExploredCountController(),
    );

final exploredCountProvider = Provider<int>(
  (ref) => ref.watch(exploredSpotsProvider).length,
);
