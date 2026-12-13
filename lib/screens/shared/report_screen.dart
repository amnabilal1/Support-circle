import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../widgets/common.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.item});

  final Listing item;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  static const _reasons = [
    'Misleading or false information',
    'Item is not as described',
    'Suspicious user or organization',
    'Inappropriate content',
    'Something else',
  ];

  String _reason = 'Item is not as described';
  final _details = TextEditingController();

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  void _send() {
    showMsg(context, 'Report sent. Thank you for keeping the community safe.');
    Navigator.of(context).pop();
  }

  Widget _choice(String label) {
    final on = label == _reason;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () => setState(() => _reason = label),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: on ? kPrimary : kBorder, width: on ? 1.6 : 1),
          ),
          child: Row(
            children: [
              Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: on ? kPrimary : kPurple, width: 2),
                ),
                child: on
                    ? Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                            color: kPrimary, shape: BoxShape.circle),
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 14.5, fontWeight: FontWeight.w700, color: kInk)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Report a listing',
      bottom: BigButton(label: 'Send report', icon: Icons.send_rounded, onTap: _send),
      children: [
        AppCard(
          child: Row(
            children: [
              IconBox(widget.item.icon, size: 46, color: kPinkBg),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.item.title,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                    Text(widget.item.owner,
                        style: const TextStyle(fontSize: 12.5, color: kMuted)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const FieldLabel('What is wrong?'),
        for (final r in _reasons) _choice(r),
        const FieldLabel('Details'),
        TextField(
          controller: _details,
          maxLines: 4,
          decoration: fieldDecoration(
              '', hint: 'Add details to help the admin team review this (optional)'),
        ),
        const SizedBox(height: 10),
        const Text(
          'Reports go to administrators. The person you report is not told who sent it.',
          style: TextStyle(fontSize: 12.5, height: 1.4, color: kMuted),
        ),
      ],
    );
  }
}
