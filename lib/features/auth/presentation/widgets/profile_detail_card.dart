import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';

class ProfileDetailCard extends StatelessWidget {
  final UserProfileEntity profile;
  final VoidCallback? onEditPersonal;
  final VoidCallback? onEditEducation;
  final VoidCallback? onEditAddress;
  final VoidCallback? onEditCredentials;

  const ProfileDetailCard({
    super.key, required this.profile, this.onEditPersonal, this.onEditEducation, this.onEditAddress, this.onEditCredentials,
  });

  Widget _buildSectionCard({
    required IconData headerIcon, required String title, VoidCallback? onEdit, required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)), child: Icon(headerIcon, color: AppColors.primary, size: 20)),
                const SizedBox(width: 12),
                Expanded(child: Text(title, style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold, color: AppColors.primary))),
                if (onEdit != null)
                  InkWell(
                    onTap: onEdit, borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: AppColors.secondary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.secondary.withValues(alpha: 0.3))),
                      child: Row(children: [const Icon(Icons.edit_outlined, size: 14, color: AppColors.secondary), const SizedBox(width: 4), Text(AppLocalizations.edit, style: const TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold, fontSize: 12.5))]),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(height: 1, thickness: 0.8, color: Color(0xFFF1F5F9)),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String label, String value, {bool showDivider = true}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 7.0),
          child: Row(
            children: [
              Container(width: 42, height: 42, decoration: const BoxDecoration(color: Color(0xFFF1F5F9), shape: BoxShape.circle), child: Icon(icon, color: AppColors.primary, size: 20)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                    const SizedBox(height: 3),
                    Text(value.isEmpty ? '-' : value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF0F172A))),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 10, thickness: 0.8, color: Color(0xFFF1F5F9)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSectionCard(
          headerIcon: Icons.person_outline, title: AppLocalizations.personalInformation, onEdit: onEditPersonal,
          children: [
            _buildContactRow(Icons.person_outline, 'Full Name', profile.fullName),
            _buildContactRow(Icons.email_outlined, 'Email Address', profile.email),
            _buildContactRow(Icons.wc_outlined, 'Gender', profile.gender),
            _buildContactRow(Icons.phone_outlined, 'Primary Mobile Number', profile.primaryPhone.isEmpty ? AppLocalizations.notProvided : profile.primaryPhone),
            _buildContactRow(Icons.phone_android_outlined, 'Secondary Mobile Number', profile.secondaryPhone.isEmpty ? AppLocalizations.notProvided : profile.secondaryPhone),
            _buildContactRow(Icons.cake_outlined, AppLocalizations.dobLabel, profile.dob, showDivider: false),
          ],
        ),
        _buildSectionCard(
          headerIcon: Icons.school_outlined, title: AppLocalizations.educationWorkDetails, onEdit: onEditEducation,
          children: [
            _buildContactRow(Icons.school_outlined, 'Highest Qualification', profile.highestDegree),
            _buildContactRow(Icons.account_balance_outlined, 'University / Institution', profile.institution),
            _buildContactRow(Icons.event_outlined, 'Year of Passing', profile.passYear),
            _buildContactRow(Icons.work_outline, 'Occupation', profile.occupation),
            _buildContactRow(Icons.timeline_outlined, 'Total Work Experience', profile.experienceYears, showDivider: false),
          ],
        ),
        _buildSectionCard(
          headerIcon: Icons.location_on_outlined, title: AppLocalizations.addressDetails, onEdit: onEditAddress,
          children: [
            _buildContactRow(Icons.home_outlined, 'Street Address', profile.streetAddress),
            if (profile.landmark.isNotEmpty) _buildContactRow(Icons.location_on_outlined, 'Landmark', profile.landmark),
            _buildContactRow(Icons.location_city_outlined, AppLocalizations.cityLabel, profile.city),
            _buildContactRow(Icons.map_outlined, AppLocalizations.stateLabel, profile.state),
            _buildContactRow(Icons.pin_drop_outlined, 'PIN / Postal Code', profile.zipCode),
            _buildContactRow(Icons.public_outlined, AppLocalizations.countryLabel, profile.country, showDivider: false),
          ],
        ),
        _buildSectionCard(
          headerIcon: Icons.badge_outlined, title: 'Account Credentials', onEdit: onEditCredentials,
          children: [
            _buildContactRow(Icons.badge_outlined, 'User ID / Employee ID / Email', profile.loginId),
            _buildContactRow(Icons.lock_outline, 'Password', '••••••••', showDivider: false),
          ],
        ),
      ],
    );
  }
}
