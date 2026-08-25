import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:equifax_assignment/core/constants/route_paths.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/core/widgets/fixed_bottom_action_bar.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/widgets/profile_detail_card.dart';

class ProfilePreviewPage extends ConsumerWidget {
  const ProfilePreviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regState = ref.watch(registrationControllerProvider);
    final regNotifier = ref.read(registrationControllerProvider.notifier);
    final draft = regState.draftProfile;

    void onCompleteRegistration() async {
      final success = await regNotifier.submitRegistration();
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.registrationSuccess), backgroundColor: AppColors.secondary),
        );
        context.go(RoutePaths.dashboard);
      } else if (context.mounted) {
        final err = ref.read(registrationControllerProvider).errorMessage ?? AppLocalizations.registrationFailed;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(err), backgroundColor: AppColors.error),
        );
      }
    }

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, Color(0xFF004080)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        child: const Icon(Icons.person_rounded, color: Colors.white, size: 32),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              draft.fullName.isNotEmpty ? draft.fullName : AppLocalizations.userDefault,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              draft.email.isNotEmpty ? draft.email : AppLocalizations.previewTitle,
                              style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.9)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ProfileDetailCard(
                  profile: draft,
                  onEditPersonal: () => regNotifier.startDirectEdit(0),
                  onEditEducation: () => regNotifier.startDirectEdit(1),
                  onEditAddress: () => regNotifier.startDirectEdit(2),
                  onEditCredentials: () => regNotifier.startDirectEdit(3),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        FixedBottomActionBar(
          child: Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: AppLocalizations.previous,
                  isOutlined: true,
                  onPressed: () => regNotifier.previousStep(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomButton(
                  text: AppLocalizations.registerButton,
                  isLoading: regState.isLoading,
                  onPressed: onCompleteRegistration,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
