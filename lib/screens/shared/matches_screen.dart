import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../core/sample_data.dart';
import '../../widgets/common.dart';
import 'detail_screen.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final isDonor = Session.role == UserRole.donor;
    final items = isDonor ? kDonorMatches : kReceiverMatches;
    return PageScaffold(
      title: 'AI matches',
      showBack: showBack,
      children: [
        Text(
          isDonor
              ? 'For your donation: Winter jackets x 5'
              : 'Donations that fit your requests',
          style: const TextStyle(fontSize: 14, color: kMuted),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: kGradient,
            borderRadius: BorderRadius.circular(22),
            boxShadow: kShadow,
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.auto_awesome_rounded, color: Colors.white),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Best use suggestion',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.white)),
                    SizedBox(height: 4),
                    Text(
                        'These jackets suit children and teens. A clothing request nearby needs exactly this. You choose who receives them.',
                        style: TextStyle(
                            fontSize: 13, height: 1.4, color: Colors.white70)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final m in items) _MatchCard(m),
      ],
    );
  }
}

class _MatchCard extends StatelessWidget {
  const _MatchCard(this.m);

  final MatchItem m;

  Widget _reason(String r) {
    final warn = r.startsWith('!');
    final text = warn ? r.substring(1) : r;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(warn ? Icons.remove_rounded : Icons.check_rounded,
            size: 16, color: warn ? const Color(0xFF9A5B00) : const Color(0xFF1E7A43)),
        const SizedBox(width: 4),
        Text(text,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: warn ? const Color(0xFF9A5B00) : kInk)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = m.listing;
    final possible = m.strength.startsWith('Possible');
    if (possible) {
      return AppCard(
        onTap: () => push(context, DetailScreen(item: item)),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                  Text('${item.owner} • ${item.distance}',
                      style: const TextStyle(fontSize: 12.5, color: kMuted)),
                ],
              ),
            ),
            Pill(m.strength),
          ],
        ),
      );
    }
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(item.title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
              ),
              Pill(m.strength,
                  kind: m.strength.startsWith('Strong') ? PillKind.green : PillKind.amber),
            ],
          ),
          const SizedBox(height: 4),
          Text('${item.owner} • ${item.distance}',
              style: const TextStyle(fontSize: 13, color: kMuted)),
          const SizedBox(height: 12),
          Wrap(spacing: 14, runSpacing: 6, children: [for (final r in m.reasons) _reason(r)]),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (item.urgency != Urgency.normal)
                Pill(urgencyText(item.urgency), kind: urgencyKind(item.urgency)),
              Pill(item.purpose),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => push(context, DetailScreen(item: item)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kPrimary,
                    side: const BorderSide(color: kPrimary, width: 1.4),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('View', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: () => showMsg(context, 'Offer sent to ${item.owner}.'),
                  style: FilledButton.styleFrom(
                    backgroundColor: kPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Offer donation',
                      style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
