import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../widgets/common.dart';
import 'done_screen.dart';

class _Doc {
  const _Doc(this.key, this.title, this.hint);

  final String key;
  final String title;
  final String hint;
}

class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key, this.phone = ''});

  final String phone;

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  late final bool _isOrg = Session.role == UserRole.organization;

  late final List<_Doc> _docs = _isOrg
      ? const [
          _Doc('registration', 'Registration certificate',
              'PDF or photo of your NGO registration'),
          _Doc('contact_id', 'Contact person ID',
              'National ID of the person managing the account'),
          _Doc('address', 'Proof of address', 'Utility bill or office rent paper'),
        ]
      : const [
          _Doc('id_front', 'National ID, front', 'Clear photo of the front side'),
          _Doc('id_back', 'National ID, back', 'Take a photo or upload a file'),
          _Doc('selfie', 'Selfie with ID', 'Hold your ID next to your face'),
        ];

  /// key -> file name once added
  final Map<String, String> _added = {};

  bool get _allAdded => _docs.every((d) => _added.containsKey(d.key));

  void _add(_Doc d) {
    setState(() => _added[d.key] = '${d.key}.jpg');
    showMsg(context, '${d.title} added (demo).');
  }

  void _submit() {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => const DoneScreen()));
  }

  Widget _docTile(_Doc d) {
    final done = _added.containsKey(d.key);
    return AppCard(
      onTap: done ? null : () => _add(d),
      child: Row(
        children: [
          IconBox(
            done ? Icons.check_circle_rounded : Icons.badge_rounded,
            size: 48,
            color: done ? kGreenBg : kSoft,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(d.title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                const SizedBox(height: 2),
                Text(done ? '${_added[d.key]} uploaded' : d.hint,
                    style: const TextStyle(fontSize: 12.5, color: kMuted)),
              ],
            ),
          ),
          Pill(done ? 'Added' : 'Upload',
              kind: done ? PillKind.green : PillKind.purple),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Verify identity',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BigButton(
            label: 'Submit for review',
            icon: Icons.send_rounded,
            onTap: _allAdded ? _submit : null,
          ),
          TextButton(
            onPressed: () => openHome(context),
            child: const Text('Skip for now',
                style: TextStyle(fontWeight: FontWeight.w700, color: kPrimary)),
          ),
        ],
      ),
      children: [
        const StepBar(current: 2),
        Text(_isOrg ? 'Verify your organization' : 'Verify your identity',
            style: const TextStyle(
                fontSize: 26, fontWeight: FontWeight.w800, color: kDark)),
        const SizedBox(height: 6),
        const Text(
          'An administrator reviews your details so everyone on the platform can trust who they are dealing with.',
          style: TextStyle(fontSize: 14.5, height: 1.45, color: kMuted),
        ),
        const SizedBox(height: 16),
        if (widget.phone.isNotEmpty && !_isOrg)
          AppCard(
            child: Row(
              children: [
                const IconBox(Icons.phone_iphone_rounded, size: 48),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Phone number',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: kInk)),
                      Text(widget.phone,
                          style: const TextStyle(fontSize: 12.5, color: kMuted)),
                    ],
                  ),
                ),
                const Pill('Verified', kind: PillKind.green),
              ],
            ),
          ),
        for (final d in _docs) _docTile(d),
        AppCard(
          color: kSoft,
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.shield_outlined, color: kPrimary),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Verification confirms your identity only. It does not rate how trustworthy you are, and documents are visible to administrators only.',
                  style: TextStyle(fontSize: 13, height: 1.4, color: kInk),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
