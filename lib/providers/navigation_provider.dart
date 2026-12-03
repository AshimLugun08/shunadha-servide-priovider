import 'package:flutter/foundation.dart';

enum AppTab { home, leads, services, schedule, wallet }

/// Lets any screen switch bottom-nav tabs (e.g. Home quick actions → Wallet).
class NavigationProvider extends ChangeNotifier {
  AppTab _tab = AppTab.home;
  AppTab get tab => _tab;
  int get index => _tab.index;

  void goTo(AppTab tab) {
    if (tab == _tab) return;
    _tab = tab;
    notifyListeners();
  }
}
