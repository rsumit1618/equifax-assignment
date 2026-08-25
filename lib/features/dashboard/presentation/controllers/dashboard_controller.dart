import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardController extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void setTabIndex(int index) {
    if (index >= 0 && index <= 1) {
      state = index;
    }
  }
}

final dashboardControllerProvider =
    NotifierProvider<DashboardController, int>(DashboardController.new);
