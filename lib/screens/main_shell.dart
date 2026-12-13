import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/models.dart';
import '../core/navigation.dart';
import 'donor/add_donation_screen.dart';
import 'donor/home_donor.dart';
import 'recipient/my_requests_screen.dart';
import 'recipient/post_request_screen.dart';
import 'shared/browse_screen.dart';
import 'shared/matches_screen.dart';
import 'shared/profile_screen.dart';

/// Bottom navigation. The middle tab opens a form instead of a page.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  bool get _isDonor => Session.role == UserRole.donor;
  bool get _isOrg => Session.role == UserRole.organization;

  void _onTap(int i) {
    if (i == 2) {
      if (_isDonor) {
        push(context, const AddDonationScreen());
      } else {
        push(context, PostRequestScreen(forOrg: _isOrg));
      }
      return;
    }
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _isDonor ? HomeDonor(onTab: _onTap) : const MyRequestsScreen(),
      BrowseScreen(showRequests: _isDonor),
      const SizedBox.shrink(),
      const MatchesScreen(showBack: false),
      const ProfileScreen(),
    ];

    const icons = [
      [Icons.home_outlined, Icons.home_rounded],
      [Icons.search_rounded, Icons.search_rounded],
      [Icons.add_circle_outline_rounded, Icons.add_circle_rounded],
      [Icons.auto_awesome_outlined, Icons.auto_awesome_rounded],
      [Icons.person_outline_rounded, Icons.person_rounded],
    ];

    final labels = _isDonor
        ? ['Home', 'Browse', 'Donate', 'Matches', 'Profile']
        : [
            'Requests',
            'Browse',
            _isOrg ? 'Bulk' : 'Request',
            'Matches',
            'Profile'
          ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _onTap,
        backgroundColor: Colors.white,
        indicatorColor: kSoft,
        height: 70,
        destinations: [
          for (var i = 0; i < labels.length; i++)
            NavigationDestination(
              icon: Icon(icons[i][0]),
              selectedIcon: Icon(icons[i][1], color: kPrimary),
              label: labels[i],
            ),
        ],
      ),
    );
  }
}
