import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/navigation.dart';
import '../../widgets/common.dart';

class DoneScreen extends StatelessWidget {
  const DoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientPage(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
            child: Column(
              children: [
                const StepBar(current: 3),
                const Spacer(),
                Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    gradient: kGradient,
                    shape: BoxShape.circle,
                    boxShadow: kShadow,
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: Colors.white, size: 70),
                ),
                const SizedBox(height: 28),
                const Text('You are all set',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 30, fontWeight: FontWeight.w800, color: kDark)),
                const SizedBox(height: 10),
                const Text(
                  'Your documents were sent to the admin team. Most reviews take less than 2 days. You can start helping right away.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, height: 1.5, color: kMuted),
                ),
                const Spacer(),
                BigButton(
                  label: 'Go to my home',
                  icon: Icons.home_rounded,
                  onTap: () => openHome(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
