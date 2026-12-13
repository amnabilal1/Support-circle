import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../core/sample_data.dart';
import '../../widgets/common.dart';
import '../shared/alerts_screen.dart';
import '../shared/detail_screen.dart';
import '../shared/matches_screen.dart';
import '../shared/track_screen.dart';
import 'add_donation_screen.dart';

class HomeDonor extends StatefulWidget {
  const HomeDonor({super.key, required this.onTab});

  final void Function(int) onTab;

  @override
  State<HomeDonor> createState() => _HomeDonorState();
}

class _HomeDonorState extends State<HomeDonor> {
  String _filter = 'All';

  int _stageFor(int group) => group == 0 ? 0 : (group == 1 ? 3 : 5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientPage(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Assalam o Alaikum',
                            style: TextStyle(fontSize: 13.5, color: kMuted)),
                        Row(
                          children: [
                            Flexible(
                              child: Text(Session.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800,
                                      color: kInk)),
                            ),
                            const SizedBox(width: 8),
                            const Pill('Verified', kind: PillKind.green),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Stack(
                    children: [
                      RoundIconButton(
                        icon: Icons.notifications_none_rounded,
                        onTap: () => push(context, const AlertsScreen()),
                      ),
                      Positioned(
                        right: 12,
                        top: 11,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: const BoxDecoration(
                              color: kPink, shape: BoxShape.circle),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _ActionCard(
                      filled: true,
                      icon: Icons.add_rounded,
                      title: 'Donate an item',
                      subtitle: 'Snap a photo, AI fills the rest',
                      onTap: () => push(context, const AddDonationScreen()),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ActionCard(
                      filled: false,
                      icon: Icons.search_rounded,
                      title: 'Find requests',
                      subtitle: 'See needs near ${Session.city}',
                      onTap: () => widget.onTab(1),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ChipRow(
                options: ['All', ...kPurposes],
                selected: _filter,
                scroll: true,
                onChanged: (v) {
                  setState(() => _filter = v);
                  widget.onTab(1);
                },
              ),
              const SizedBox(height: 16),
              AppCard(
                onTap: () => push(context, const MatchesScreen()),
                color: kPinkBg,
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16)),
                      child: const Icon(Icons.auto_awesome_rounded, color: kDanger),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('3 requests match your jackets',
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: kInk)),
                          SizedBox(height: 3),
                          Text('AI found people nearby who need winter clothing.',
                              style: TextStyle(fontSize: 12.5, color: kMuted)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: kPrimary),
                  ],
                ),
              ),
              const SectionHeader('My donations'),
              for (final e in kMyDonations)
                ItemRow(
                  e,
                  onTap: () => push(
                      context,
                      TrackScreen(title: e.title, stage: _stageFor(e.group))),
                ),
              SectionHeader('Urgent near you',
                  action: 'See all', onAction: () => widget.onTab(1)),
              ListingCard(
                kRequests[0],
                onTap: () => push(context, DetailScreen(item: kRequests[0])),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.filled,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool filled;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = filled ? Colors.white : kInk;
    final sub = filled ? Colors.white70 : kMuted;
    return Container(
      height: 170,
      decoration: BoxDecoration(
        gradient: filled ? kGradient : null,
        color: filled ? null : Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: kShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: filled ? Colors.white24 : kSoft,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: filled ? Colors.white : kPrimary),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w800, color: fg)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: TextStyle(fontSize: 12.5, height: 1.3, color: sub)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
