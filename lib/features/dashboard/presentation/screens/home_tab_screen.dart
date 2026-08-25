import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';
import 'package:equifax_assignment/core/widgets/base_screen.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/auth_controller.dart';

class HomeTabScreen extends BaseStatelessScreen {
  const HomeTabScreen({super.key});

  @override
  Color? get backgroundColor => Colors.transparent;

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final user = authState.userProfile;
    final userName = (user != null && user.fullName.isNotEmpty)
        ? user.fullName
        : AppLocalizations.userDefault;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Welcome, $userName!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.welcomeSubtitle,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
