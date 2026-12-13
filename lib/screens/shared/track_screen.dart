import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../widgets/common.dart';
import '../../core/models.dart';

class TrackScreen extends StatefulWidget {
  const TrackScreen({super.key, required this.title, required this.stage});

  final String title;

  /// 0 available ... 5 completed
  final int stage;

  @override
  State<TrackScreen> createState() => _TrackScreenState();
}

class _TrackScreenState extends State<TrackScreen> {
  late int _stage = widget.stage;

  static const _steps = [
    ['Available', 'Listed on 4 Nov, 10:20'],
    ['Matched', 'AI suggested a request, 4 Nov'],
    ['Accepted', 'Hina Q. accepted, 5 Nov'],
    ['In delivery', 'Pickup arranged for 8 Nov'],
    ['Delivered', 'Waiting for recipient'],
    ['Completed', 'Both sides confirm'],
  ];

  Widget _step(int i) {
    final done = i <= _stage;
    final current = i == _stage;
    final last = i == _steps.length - 1;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? kPrimary : Colors.white,
                  border: Border.all(color: done ? kPrimary : kBorder, width: 2),
                ),
                child: Icon(done ? Icons.check_rounded : Icons.circle,
                    size: done ? 15 : 8, color: done ? Colors.white : kBorder),
              ),
              if (!last)
                Expanded(
                  child: Container(
                    width: 2,
                    color: i < _stage ? kPrimary : kBorder,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_steps[i][0],
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: current ? FontWeight.w800 : FontWeight.w600,
                          color: done ? kInk : kMuted)),
                  const SizedBox(height: 2),
                  Text(_steps[i][1],
                      style: const TextStyle(fontSize: 12.5, color: kMuted)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final label = _stage >= 5
        ? 'Completed'
        : (_stage == 4 ? 'Confirm completion' : 'Mark as delivered');
    return PageScaffold(
      title: 'Track donation',
      bottom: BigButton(
        label: label,
        icon: _stage >= 5 ? Icons.check_circle_rounded : Icons.local_shipping_rounded,
        onTap: _stage >= 5
            ? null
            : () => setState(() {
                  _stage++;
                }),
      ),
      children: [
        AppCard(
          child: Row(
            children: [
              const IconBox(Icons.checkroom_rounded, size: 50),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.title,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                    const SizedBox(height: 2),
                    const Text('To Hina Q. • Sadaqah',
                        style: TextStyle(fontSize: 12.5, color: kMuted)),
                  ],
                ),
              ),
              Pill(_stage >= 5 ? 'Completed' : (_stage >= 3 ? 'In delivery' : 'Available'),
                  kind: _stage >= 5 ? PillKind.green : PillKind.amber),
            ],
          ),
        ),
        AppCard(
          padding: const EdgeInsets.all(20),
          child: Column(children: [for (var i = 0; i < _steps.length; i++) _step(i)]),
        ),
        AppCard(
          child: Row(
            children: [
              const Avatar('Hina Qureshi', size: 44),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hina Q.',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                    Text('Verified recipient • 3.1 km',
                        style: TextStyle(fontSize: 12.5, color: kMuted)),
                  ],
                ),
              ),
              RoundIconButton(
                icon: Icons.chat_bubble_outline_rounded,
                onTap: () => showMsg(context, 'Chat opens here (demo).'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
