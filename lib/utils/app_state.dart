import 'package:flutter/foundation.dart';

// shared state: which cafes are favourites (index in AppData.cafes).
// Search and Profile both listen to this, so they stay in sync.
class AppState {
  static final ValueNotifier<Set<int>> favourites =
  ValueNotifier<Set<int>>({0});

  static void toggleFavourite(int index) {
    final updated = Set<int>.from(favourites.value);
    if (updated.contains(index)) {
      updated.remove(index);
    } else {
      updated.add(index);
    }
    // a new Set is assigned so the listeners know it changed
    favourites.value = updated;
  }
}