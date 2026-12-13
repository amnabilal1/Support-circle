import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/sample_data.dart';
import '../../widgets/common.dart';
import 'detail_screen.dart';
import '../../core/navigation.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key, required this.showRequests, this.showBack = false});

  final bool showRequests;
  final bool showBack;

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  late bool _requests = widget.showRequests;
  String _filter = 'All';
  String _query = '';

  Widget _seg(String label, bool on, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            boxShadow: on ? kShadow : null,
          ),
          child: Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w800, color: on ? kPrimary : kMuted)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final source = _requests ? kRequests : kDonations;
    final list = source.where((Listing l) {
      final okPurpose = _filter == 'All' || l.purpose == _filter;
      final okText =
          _query.isEmpty || l.title.toLowerCase().contains(_query.toLowerCase());
      return okPurpose && okText;
    }).toList();

    return PageScaffold(
      title: 'Browse',
      showBack: widget.showBack,
      children: [
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: fieldDecoration('', icon: Icons.search_rounded).copyWith(
            hintText: 'Search items, e.g. winter clothes',
            suffixIcon: const Icon(Icons.tune_rounded, color: kPrimary),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(color: kSoft, borderRadius: BorderRadius.circular(16)),
          child: Row(
            children: [
              _seg('Requests', _requests, () => setState(() => _requests = true)),
              _seg('Donations', !_requests, () => setState(() => _requests = false)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ChipRow(
          options: ['All', ...kPurposes],
          selected: _filter,
          scroll: true,
          onChanged: (v) => setState(() => _filter = v),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Icon(Icons.location_on_rounded, size: 16, color: kPrimary),
            const SizedBox(width: 4),
            Text('Within 10 km of ${Session.city}',
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: kInk)),
            const Spacer(),
            const Text('Sort: Urgency', style: TextStyle(fontSize: 13, color: kMuted)),
          ],
        ),
        const SizedBox(height: 12),
        if (list.isEmpty) const EmptyNote('Nothing matches this search.'),
        for (final l in list)
          ListingCard(l, onTap: () => push(context, DetailScreen(item: l))),
      ],
    );
  }
}
