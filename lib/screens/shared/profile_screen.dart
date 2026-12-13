import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../widgets/common.dart';
import 'alerts_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.showBack = false});

  final bool showBack;

  Widget _tile(IconData icon, String title, {Widget? trailing, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            IconBox(icon, size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700, color: kInk)),
            ),
            trailing ?? const Icon(Icons.chevron_right_rounded, color: kMuted),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w800, color: kPrimary)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 12.5, color: kMuted)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDonor = Session.role == UserRole.donor;
    return PageScaffold(
      title: 'Profile',
      showBack: showBack,
      children: [
        Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: kShadow,
                ),
                child: Avatar(Session.name, size: 84),
              ),
              const SizedBox(height: 12),
              Text(Session.name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800, color: kInk)),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  Pill(roleLabel(Session.role)),
                  const Pill('Verified', kind: PillKind.green),
                ],
              ),
              const SizedBox(height: 8),
              Text('${Session.city} • Member since Oct 2026',
                  style: const TextStyle(fontSize: 13, color: kMuted)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        AppCard(
          child: Row(
            children: [
              _stat('3', isDonor ? 'Donations' : 'Requests'),
              Container(width: 1, height: 36, color: kBorder),
              _stat('1', 'Completed'),
              Container(width: 1, height: 36, color: kBorder),
              _stat('2', 'Matched'),
            ],
          ),
        ),
        const SectionHeader('Activity'),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _tile(Icons.history_rounded,
                  isDonor ? 'Donation history' : 'Request history',
                  onTap: () => showMsg(context, 'History is a demo.')),
              const Divider(height: 1, indent: 68, color: kBorder),
              _tile(Icons.shield_outlined, 'Verification status',
                  trailing: const Pill('Approved', kind: PillKind.green)),
              const Divider(height: 1, indent: 68, color: kBorder),
              _tile(Icons.notifications_none_rounded, 'Notification settings',
                  onTap: () => push(context, const AlertsScreen())),
              const Divider(height: 1, indent: 68, color: kBorder),
              _tile(Icons.flag_outlined, 'My reports',
                  onTap: () => showMsg(context, 'Your reports are a demo.')),
              const Divider(height: 1, indent: 68, color: kBorder),
              _tile(Icons.translate_rounded, 'Language',
                  trailing: const Text('English',
                      style: TextStyle(fontSize: 14, color: kMuted))),
            ],
          ),
        ),
        const SizedBox(height: 16),
        BigButton(
          label: 'Log out',
          icon: Icons.logout_rounded,
          outlined: true,
          danger: true,
          onTap: () => logout(context),
        ),
      ],
    );
  }
}
