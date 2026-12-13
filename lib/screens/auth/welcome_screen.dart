import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../widgets/logo.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  UserRole _role = UserRole.donor;

  static const _roles = <_RoleInfo>[
    _RoleInfo(
      role: UserRole.donor,
      title: 'Donor',
      description:
          'I have items to give: clothes, food, books, medical aid and more',
      icon: Icons.volunteer_activism_rounded,
    ),
    _RoleInfo(
      role: UserRole.recipient,
      title: 'Recipient',
      description: 'I need specific items and want to post a request',
      icon: Icons.person_rounded,
    ),
    _RoleInfo(
      role: UserRole.organization,
      title: 'Organization',
      description:
          'We are a charity or NGO that requests and distributes donations',
      icon: Icons.apartment_rounded,
    ),
  ];

  void _continue(bool signUp) {
    push(context, LoginScreen(role: _role, startAsSignUp: signUp));
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kBg0, kBg1],
            stops: [0.0, 0.35],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              child: CustomPaint(
                size: Size(w * 0.65, h * 0.17),
                painter: _CornerWavePainter(),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomPaint(
                            size: const Size(76, 99),
                            painter: LogoPainter(),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Welcome to\nSupport Circle',
                            style: TextStyle(
                              fontSize: 30,
                              height: 1.15,
                              fontWeight: FontWeight.w800,
                              color: kDark,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Tell us how you will use the app. You will get a home screen made for your role.',
                            style: TextStyle(
                                fontSize: 15, height: 1.45, color: kMuted),
                          ),
                          const SizedBox(height: 24),
                          for (final info in _roles) ...[
                            _RoleCard(
                              info: info,
                              selected: info.role == _role,
                              onTap: () => setState(() => _role = info.role),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: FilledButton(
                            onPressed: () => _continue(true),
                            style: FilledButton.styleFrom(
                              backgroundColor: kPrimary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text('Continue',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w700)),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Already have an account?',
                                style: TextStyle(fontSize: 14, color: kMuted)),
                            TextButton(
                              onPressed: () => _continue(false),
                              child: const Text('Log in',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: kPrimary)),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () => push(
                              context,
                              const LoginScreen(
                                  role: UserRole.admin, startAsSignUp: false)),
                          child: const Text('Administrator sign in',
                              style:
                                  TextStyle(fontSize: 13, color: kMuted)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleInfo {
  const _RoleInfo({
    required this.role,
    required this.title,
    required this.description,
    required this.icon,
  });

  final UserRole role;
  final String title;
  final String description;
  final IconData icon;
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.info,
    required this.selected,
    required this.onTap,
  });

  final _RoleInfo info;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: info.title,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? kPrimary : kBorder,
              width: 1.6,
            ),
            boxShadow: selected
                ? const [BoxShadow(color: kBorder, spreadRadius: 3)]
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: kSoft,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(info.icon, size: 28, color: kPrimary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(info.title,
                        style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: kDark)),
                    const SizedBox(height: 2),
                    Text(info.description,
                        style: const TextStyle(
                            fontSize: 13, height: 1.35, color: kMuted)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? kPrimary : Colors.transparent,
                  border: Border.all(
                    color: selected ? kPrimary : const Color(0xFFB9A2F0),
                    width: 2,
                  ),
                ),
                child: selected
                    ? const Icon(Icons.check_rounded,
                        size: 16, color: Colors.white)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CornerWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..cubicTo(w * 0.8, h * 0.35, w * 0.45, h * 0.6, 0, h)
      ..close();
    canvas.drawPath(
        path, Paint()..color = const Color(0xFFDCCBFA).withValues(alpha: 0.55));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
