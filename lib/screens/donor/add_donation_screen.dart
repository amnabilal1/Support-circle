import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../widgets/common.dart';

class AddDonationScreen extends StatefulWidget {
  const AddDonationScreen({super.key});

  @override
  State<AddDonationScreen> createState() => _AddDonationScreenState();
}

class _AddDonationScreenState extends State<AddDonationScreen> {
  final _title = TextEditingController(text: 'Winter jackets');
  bool _photo = false;
  int _qty = 5;
  String _condition = 'Good';
  String _purpose = 'Sadaqah';

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  void _post() {
    showMsg(context, 'Donation posted. People near you can now see it.');
    Navigator.of(context).pop();
  }

  Widget _photoBox() {
    return GestureDetector(
      onTap: () => setState(() => _photo = true),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: kSoft,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kBorder),
        ),
        child: Stack(
          children: [
            const Center(
                child: Icon(Icons.checkroom_rounded, size: 60, color: kPrimary)),
            Positioned(
              right: 10,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: const BoxDecoration(gradient: kGradient, shape: BoxShape.circle),
                child: Icon(_photo ? Icons.check_rounded : Icons.add_a_photo_rounded,
                    color: Colors.white, size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _aiCard() {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kPinkBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome_rounded, color: kDanger, size: 16),
              SizedBox(width: 6),
              Text('AI DETECTED',
                  style: TextStyle(
                      fontSize: 11.5, fontWeight: FontWeight.w800, color: kDanger)),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Winter jacket',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
          const SizedBox(height: 4),
          const Text('Category: Clothing › Winter wear\nLooks like: adult, dark colour',
              style: TextStyle(fontSize: 12.5, height: 1.35, color: kMuted)),
          const Spacer(),
          GestureDetector(
            onTap: () => showMsg(context, 'Category picker is a demo.'),
            child: const Text('Change category',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: kPrimary)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Add a donation',
      bottom: BigButton(
        label: 'Post donation',
        icon: Icons.volunteer_activism_rounded,
        onTap: _post,
      ),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _photoBox()),
            const SizedBox(width: 12),
            Expanded(
              child: _photo
                  ? _aiCard()
                  : Container(
                      height: 160,
                      padding: const EdgeInsets.all(14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: kShadow,
                      ),
                      child: const Text(
                        'Tap the photo to add an image. AI fills in the title and category for you.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, height: 1.4, color: kMuted),
                      ),
                    ),
            ),
          ],
        ),
        const FieldLabel('Title'),
        TextField(controller: _title, decoration: fieldDecoration('')),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FieldLabel('Quantity'),
                  QtyStepper(value: _qty, onChanged: (v) => setState(() => _qty = v)),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FieldLabel('Condition'),
                  ChipRow(
                    options: const ['New', 'Good', 'Fair'],
                    selected: _condition,
                    onChanged: (v) => setState(() => _condition = v),
                  ),
                ],
              ),
            ),
          ],
        ),
        const FieldLabel('Donation purpose'),
        ChipRow(
          options: kPurposes,
          selected: _purpose,
          onChanged: (v) => setState(() => _purpose = v),
        ),
        const SizedBox(height: 16),
        AppCard(
          color: kWarnBg,
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline_rounded, color: Color(0xFF9A5B00)),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Quality check: add the size and say if the jackets are for men, women or children. Matching works better with it.',
                  style: TextStyle(fontSize: 13, height: 1.4, color: Color(0xFF5C3B00)),
                ),
              ),
            ],
          ),
        ),
        AppCard(
          child: Row(
            children: [
              const Icon(Icons.location_on_rounded, color: kPrimary),
              const SizedBox(width: 10),
              Expanded(
                child: Text('Pickup area: ${Session.city}, Block 14',
                    style: const TextStyle(fontSize: 14, color: kInk)),
              ),
              TextButton(
                onPressed: () => showMsg(context, 'Location picker is a demo.'),
                child: const Text('Edit',
                    style: TextStyle(fontWeight: FontWeight.w800, color: kPrimary)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
