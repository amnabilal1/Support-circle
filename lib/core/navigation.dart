import 'package:flutter/material.dart';

import '../screens/admin/admin_shell.dart';
import '../screens/auth/welcome_screen.dart';
import '../screens/main_shell.dart';
import 'models.dart';

/// Opens the home for the current role and clears the back stack.
void openHome(BuildContext context) {
  final Widget target =
      Session.role == UserRole.admin ? const AdminShell() : const MainShell();
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => target),
    (route) => false,
  );
}

void logout(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const WelcomeScreen()),
    (route) => false,
  );
}

void push(BuildContext context, Widget page) {
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
}
