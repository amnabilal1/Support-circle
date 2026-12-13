import 'package:flutter/material.dart';

import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../core/sample_data.dart';
import '../../widgets/common.dart';
import '../shared/track_screen.dart';
import 'post_request_screen.dart';

/// Requests the recipient (or organization) has posted, with filters.
class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});

  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen> {
  String _filter = 'All';

  static const _groups = {'Open': 0, 'Matched': 1, 'Completed': 2};

  @override
  Widget build(BuildContext context) {
    final isOrg = Session.role == UserRole.organization;
    final source = isOrg ? kOrgRequests : kMyRequests;
    final list = _filter == 'All'
        ? source
        : source.where((e) => e.group == _groups[_filter]).toList();

    return PageScaffold(
      title: isOrg ? 'Our requests' : 'My requests',
      showBack: false,
      actions: [
        Container(
          decoration: BoxDecoration(
            gradient: kGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: kShadow,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => push(context,
                  PostRequestScreen(forOrg: isOrg)),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add_rounded, color: Colors.white, size: 18),
                    SizedBox(width: 4),
                    Text('New',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
      children: [
        ChipRow(
          options: const ['All', 'Open', 'Matched', 'Completed'],
          selected: _filter,
          scroll: true,
          onChanged: (v) => setState(() => _filter = v),
        ),
        const SizedBox(height: 16),
        if (list.isEmpty) const EmptyNote('Nothing in this list yet.'),
        for (final e in list)
          EntryCard(
            e,
            onTap: () => push(
                context,
                TrackScreen(
                    title: e.title,
                    stage: e.group == 0 ? 0 : (e.group == 1 ? 3 : 5))),
          ),
      ],
    );
  }
}
