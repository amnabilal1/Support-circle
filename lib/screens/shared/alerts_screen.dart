import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/sample_data.dart';
import '../../widgets/common.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String _filter = 'All';

  late final List<AlertItem> _items = Session.role == UserRole.donor
      ? kAlertsDonor
      : (Session.role == UserRole.recipient ? kAlertsRecipient : kAlertsOrg);

  static const _kinds = {'Matches': 0, 'Updates': 1, 'Urgent': 2};

  @override
  Widget build(BuildContext context) {
    final list = _filter == 'All'
        ? _items
        : _items.where((a) => a.kind == _kinds[_filter]).toList();
    return PageScaffold(
      title: 'Notifications',
      showBack: widget.showBack,
      actions: [
        TextButton(
          onPressed: () => setState(() {
            for (final a in _items) {
              a.unread = false;
            }
          }),
          child: const Text('Mark all read',
              style: TextStyle(fontWeight: FontWeight.w800, color: kPrimary)),
        ),
      ],
      children: [
        ChipRow(
          options: const ['All', 'Matches', 'Updates', 'Urgent'],
          selected: _filter,
          scroll: true,
          onChanged: (v) => setState(() => _filter = v),
        ),
        const SizedBox(height: 16),
        if (list.isEmpty) const EmptyNote('No notifications here.'),
        for (final a in list)
          AppCard(
            onTap: () => setState(() => a.unread = false),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconBox(
                  a.icon,
                  size: 46,
                  color: a.kind == 2
                      ? kPinkBg
                      : (a.kind == 1 ? kGreenBg : kSoft),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(a.title,
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: kInk)),
                          ),
                          if (a.unread)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                  color: kPink, shape: BoxShape.circle),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(a.body,
                          style: const TextStyle(
                              fontSize: 13, height: 1.4, color: kMuted)),
                      const SizedBox(height: 6),
                      Text(a.time,
                          style: const TextStyle(fontSize: 12, color: kMuted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
