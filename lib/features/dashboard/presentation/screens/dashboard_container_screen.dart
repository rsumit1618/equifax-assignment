import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:equifax_assignment/core/constants/route_paths.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';
import 'package:equifax_assignment/core/widgets/base_screen.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/auth_controller.dart';
import 'package:equifax_assignment/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:equifax_assignment/features/dashboard/presentation/controllers/profile_tab_controller.dart';
import 'package:equifax_assignment/features/dashboard/presentation/screens/home_tab_screen.dart';
import 'package:equifax_assignment/features/dashboard/presentation/screens/profile_tab_screen.dart';

class DashboardContainerScreen extends BaseStatelessScreen {
  const DashboardContainerScreen({super.key});

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(dashboardControllerProvider);
    if (currentIndex == 0) {
      return AppBar(
        centerTitle: false,
        title: Text(AppLocalizations.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: AppLocalizations.logout,
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(AppLocalizations.logoutDialogTitle),
                  content: Text(AppLocalizations.logoutDialogContent),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(AppLocalizations.cancel)),
                    TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(AppLocalizations.logout, style: const TextStyle(color: Colors.red))),
                  ],
                ),
              );
              if (confirm == true) {
                await ref.read(authControllerProvider.notifier).logout();
                if (context.mounted) context.go(RoutePaths.login);
              }
            },
          ),
        ],
      );
    } else {
      final profileTabState = ref.watch(profileTabControllerProvider);
      final profileTabNotifier = ref.watch(profileTabControllerProvider.notifier);

      return AppBar(
        centerTitle: false,
        title: Text(AppLocalizations.userProfileTitle),
        actions: [
          IconButton(
            icon: Icon(profileTabState.isEditing ? Icons.close : Icons.edit_note),
            tooltip: profileTabState.isEditing ? AppLocalizations.cancel : AppLocalizations.editProfile,
            onPressed: () => profileTabNotifier.toggleEditing(),
          ),
        ],
      );
    }
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(dashboardControllerProvider);
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border, width: 0.8)),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        elevation: 8,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
        onTap: (index) => ref.read(dashboardControllerProvider.notifier).setTabIndex(index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: AppLocalizations.homeTab,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: AppLocalizations.profileTab,
          ),
        ],
      ),
    );
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(dashboardControllerProvider);
    return IndexedStack(
      index: currentIndex,
      children: const [
        HomeTabScreen(),
        ProfileTabScreen(),
      ],
    );
  }
}
