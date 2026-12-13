import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../widgets/common.dart';
import 'report_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.item});

  final Listing item;

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 14, color: kMuted)),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w800, color: kInk)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isReq = item.kind == ListingKind.request;
    final urgent = item.urgency == Urgency.urgent;
    return Scaffold(
      body: GradientPage(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  children: [
                    Row(
                      children: [
                        RoundIconButton(
                          icon: Icons.arrow_back_rounded,
                          onTap: () => Navigator.of(context).maybePop(),
                        ),
                        const Spacer(),
                        RoundIconButton(
                          icon: Icons.flag_outlined,
                          onTap: () => push(context, ReportScreen(item: item)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 170,
                      decoration: BoxDecoration(
                        color: urgent ? kPinkBg : kSoft,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Center(
                        child: Icon(item.icon,
                            size: 70, color: urgent ? kDanger : kPrimary),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        if (isReq && urgent)
                          const Pill('Urgent', kind: PillKind.pink),
                        Pill(item.purpose),
                        Pill(isReq ? 'Request' : 'Donation'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(item.title,
                        style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: kInk,
                            letterSpacing: -0.3)),
                    const SizedBox(height: 14),
                    AppCard(
                      child: Row(
                        children: [
                          Avatar(item.owner, size: 46),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.owner,
                                    style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: kInk)),
                                Text('${item.ownerType} • ${item.city}',
                                    style: const TextStyle(
                                        fontSize: 12.5, color: kMuted)),
                              ],
                            ),
                          ),
                          if (item.verified)
                            const Pill('Verified', kind: PillKind.green),
                        ],
                      ),
                    ),
                    AppCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          if (item.needed.isNotEmpty)
                            _row(isReq ? 'Needed' : 'Includes', item.needed),
                          _row('Quantity', '${item.quantity}'),
                          _row('Distance', item.distance),
                          _row('Purpose', item.purpose),
                        ],
                      ),
                    ),
                    if (item.aiNote != null)
                      AppCard(
                        color: kPinkBg,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.auto_awesome_rounded, color: kDanger),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(item.aiNote!,
                                  style: const TextStyle(
                                      fontSize: 13, height: 1.4, color: kInk)),
                            ),
                          ],
                        ),
                      ),
                    const SectionHeader('Description'),
                    Text(item.description,
                        style: const TextStyle(
                            fontSize: 15, height: 1.5, color: kInk)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: BigButton(
                        label: isReq ? 'Offer to donate' : 'Request this',
                        icon: Icons.handshake_rounded,
                        onTap: () {
                          showMsg(context, isReq
                              ? 'Offer sent to ${item.owner}.'
                              : 'Request sent to ${item.owner}.');
                          Navigator.of(context).maybePop();
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    RoundIconButton(
                      icon: Icons.chat_bubble_outline_rounded,
                      size: 56,
                      onTap: () => showMsg(context, 'Chat opens here (demo).'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
