import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../core/sample_data.dart';
import '../../widgets/common.dart';

/// Administrator area: Overview, Verify, Reports and Log out.
class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 0;

  void _onTap(int i) {
    if (i == 3) {
      logout(context);
      return;
    }
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          AdminHome(onTab: _onTap),
          const AdminVerify(),
          const AdminReports(),
          const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _onTap,
        backgroundColor: Colors.white,
        indicatorColor: kSoft,
        height: 70,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded, color: kPrimary),
              label: 'Overview'),
          NavigationDestination(
              icon: Icon(Icons.verified_user_outlined),
              selectedIcon: Icon(Icons.verified_user_rounded, color: kPrimary),
              label: 'Verify'),
          NavigationDestination(
              icon: Icon(Icons.flag_outlined),
              selectedIcon: Icon(Icons.flag_rounded, color: kPrimary),
              label: 'Reports'),
          NavigationDestination(
              icon: Icon(Icons.logout_rounded), label: 'Log out'),
        ],
      ),
    );
  }
}

PillKind _statusKind(String s) {
  if (s == 'Approved') return PillKind.green;
  if (s == 'Rejected') return PillKind.pink;
  if (s == 'Resolved') return PillKind.green;
  if (s == 'In review') return PillKind.amber;
  return PillKind.amber;
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label, this.color);

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: kShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value,
                style: TextStyle(
                    fontSize: 30, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 13, color: kMuted)),
          ],
        ),
      ),
    );
  }
}

class _Attention extends StatelessWidget {
  const _Attention({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.kind,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;
  final PillKind kind;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          IconBox(icon, size: 46),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                Text(subtitle,
                    style: const TextStyle(fontSize: 12.5, color: kMuted)),
              ],
            ),
          ),
          Pill(tag, kind: kind),
        ],
      ),
    );
  }
}

class AdminHome extends StatelessWidget {
  const AdminHome({super.key, required this.onTab});

  final void Function(int) onTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientPage(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              const Text('Administrator',
                  style: TextStyle(fontSize: 14, color: kMuted)),
              const Text('Dashboard',
                  style: TextStyle(
                      fontSize: 28, fontWeight: FontWeight.w800, color: kInk)),
              const SizedBox(height: 18),
              const Row(children: [
                _Stat('7', 'Pending verifications', kPrimary),
                SizedBox(width: 12),
                _Stat('3', 'Open reports', kDanger),
              ]),
              const SizedBox(height: 12),
              const Row(children: [
                _Stat('42', 'Active donations', kInk),
                SizedBox(width: 12),
                _Stat('31', 'Active requests', kInk),
              ]),
              const SectionHeader('Needs attention'),
              _Attention(
                icon: Icons.apartment_rounded,
                title: 'Noor Welfare Trust',
                subtitle: 'Organization verification',
                tag: 'Review',
                kind: PillKind.purple,
                onTap: () => onTab(1),
              ),
              _Attention(
                icon: Icons.flag_rounded,
                title: 'Item not as described',
                subtitle: 'Reported listing • 1 hour ago',
                tag: 'Open',
                kind: PillKind.pink,
                onTap: () => onTab(2),
              ),
              _Attention(
                icon: Icons.warning_amber_rounded,
                title: 'Urgent request flagged by AI',
                subtitle: 'Food packs for 8 families',
                tag: 'Urgent',
                kind: PillKind.amber,
                onTap: () => onTab(2),
              ),
              const SectionHeader('Recent activity'),
              const AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Amna B. listed Winter jackets x 5',
                        style: TextStyle(fontSize: 14, color: kInk)),
                    Divider(height: 22, color: kBorder),
                    Text('Hina Q. accepted a donation',
                        style: TextStyle(fontSize: 14, color: kInk)),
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

class AdminVerify extends StatefulWidget {
  const AdminVerify({super.key});

  @override
  State<AdminVerify> createState() => _AdminVerifyState();
}

class _AdminVerifyState extends State<AdminVerify> {
  Future<void> _open(Applicant a) async {
    await Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => AdminReview(applicant: a)));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientPage(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              const TabHeader(
                title: 'Verify accounts',
                subtitle: 'Check documents before users can post or accept items.',
              ),
              const SizedBox(height: 16),
              for (final a in AdminData.applicants)
                AppCard(
                  onTap: () => _open(a),
                  child: Row(
                    children: [
                      Avatar(a.name, size: 46),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(a.name,
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: kInk)),
                            Text('${a.type} • ${a.city} • ${a.applied}',
                                style: const TextStyle(
                                    fontSize: 12.5, color: kMuted)),
                          ],
                        ),
                      ),
                      Pill(a.status, kind: _statusKind(a.status)),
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

class TabHeader extends StatelessWidget {
  const TabHeader({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 26, fontWeight: FontWeight.w800, color: kInk)),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!,
              style: const TextStyle(fontSize: 14, height: 1.4, color: kMuted)),
        ],
      ],
    );
  }
}

class AdminReview extends StatelessWidget {
  const AdminReview({super.key, required this.applicant});

  final Applicant applicant;

  void _set(BuildContext context, String status, String msg) {
    applicant.status = status;
    showMsg(context, msg);
    Navigator.of(context).pop();
  }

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
    return PageScaffold(
      title: 'Review verification',
      bottom: Row(
        children: [
          Expanded(
            child: BigButton(
              label: 'Reject',
              outlined: true,
              danger: true,
              onTap: () => _set(context, 'Rejected',
                  '${applicant.name} was rejected.'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: BigButton(
              label: 'Ask for more',
              outlined: true,
              onTap: () => _set(context, 'In review',
                  'We asked ${applicant.name} for more documents.'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: BigButton(
              label: 'Approve',
              onTap: () => _set(context, 'Approved',
                  '${applicant.name} is verified.'),
            ),
          ),
        ],
      ),
      children: [
        AppCard(
          child: Row(
            children: [
              Avatar(applicant.name, size: 50),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(applicant.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
                    Text('${applicant.type} • ${applicant.city}',
                        style: const TextStyle(fontSize: 12.5, color: kMuted)),
                    Text(applicant.applied,
                        style: const TextStyle(fontSize: 12.5, color: kMuted)),
                  ],
                ),
              ),
              Pill(applicant.status, kind: _statusKind(applicant.status)),
            ],
          ),
        ),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              _row('Contact person', applicant.contact),
              _row('Phone', applicant.phone),
              _row('Address', applicant.address),
            ],
          ),
        ),
        const FieldLabel('Documents'),
        for (final d in applicant.docs)
          AppCard(
            child: Row(
              children: [
                IconBox(
                    d[1].startsWith('PDF')
                        ? Icons.description_rounded
                        : Icons.badge_rounded,
                    size: 46),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d[0],
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                      Text(d[1],
                          style: const TextStyle(fontSize: 12.5, color: kMuted)),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => showMsg(context, 'Opens ${d[0]} (demo).'),
                  child: const Text('View',
                      style: TextStyle(fontWeight: FontWeight.w800, color: kPrimary)),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        const Text(
          'Verification confirms identity and records only. The system does not judge Zakat eligibility or give a trust score.',
          style: TextStyle(fontSize: 12.5, height: 1.4, color: kMuted),
        ),
      ],
    );
  }
}

class AdminReports extends StatefulWidget {
  const AdminReports({super.key});

  @override
  State<AdminReports> createState() => _AdminReportsState();
}

class _AdminReportsState extends State<AdminReports> {
  String _filter = 'Open';

  @override
  Widget build(BuildContext context) {
    final list = AdminData.reports
        .where((r) => r.status == _filter)
        .toList();
    return Scaffold(
      body: GradientPage(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              const TabHeader(title: 'Reports'),
              const SizedBox(height: 14),
              ChipRow(
                options: const ['Open', 'In review', 'Resolved'],
                selected: _filter,
                scroll: true,
                onChanged: (v) => setState(() => _filter = v),
              ),
              const SizedBox(height: 16),
              if (list.isEmpty)
                const AppCard(
                    child: Text('No reports here.', style: TextStyle(color: kMuted))),
              for (final r in list)
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(r.reason,
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: kInk)),
                          ),
                          Pill(r.status, kind: _statusKind(r.status)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text('Listing: ${r.listing}',
                          style: const TextStyle(fontSize: 13, color: kMuted)),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: kSoft, borderRadius: BorderRadius.circular(14)),
                        child: Text(r.note,
                            style: const TextStyle(
                                fontSize: 13.5, height: 1.4, color: kInk)),
                      ),
                      const SizedBox(height: 10),
                      Text('Reported by ${r.reporter} • ${r.time}',
                          style: const TextStyle(fontSize: 12.5, color: kMuted)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() => r.status = 'Resolved');
                                showMsg(context, 'Report dismissed.');
                              },
                              child: const Text('Dismiss'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() => r.status = 'In review');
                                showMsg(context, 'Warning sent to ${r.owner}.');
                              },
                              child: const Text('Warn user'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                  backgroundColor: kPrimary),
                              onPressed: () {
                                setState(() => r.status = 'Resolved');
                                showMsg(context, 'Listing removed.');
                              },
                              child: const Text('Remove'),
                            ),
                          ),
                        ],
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
