import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../widgets/common.dart';

class PostRequestScreen extends StatefulWidget {
  const PostRequestScreen({super.key, this.forOrg = false});

  final bool forOrg;

  @override
  State<PostRequestScreen> createState() => _PostRequestScreenState();
}

class _PostRequestScreenState extends State<PostRequestScreen> {
  final _item = TextEditingController(text: 'Winter clothing for children');
  final _desc = TextEditingController(
      text:
          'We are three children aged 4, 7 and 10. It is getting very cold and they have no warm clothes. We need jackets and sweaters as soon as possible.');
  int _qty = 6;
  String _urgency = 'High';
  String _purpose = 'Sadaqah';

  @override
  void dispose() {
    _item.dispose();
    _desc.dispose();
    super.dispose();
  }

  void _submit() {
    showMsg(context, 'Request posted. AI is looking for matching donors.');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: widget.forOrg ? 'Bulk request' : 'Post a request',
      bottom: BigButton(label: 'Submit request', icon: Icons.send_rounded, onTap: _submit),
      children: [
        const FieldLabel('What do you need?'),
        TextField(
          controller: _item,
          decoration: fieldDecoration('', icon: Icons.search_rounded),
        ),
        const FieldLabel('Describe the situation'),
        TextField(
          controller: _desc,
          maxLines: 4,
          decoration: fieldDecoration(''),
        ),
        const SizedBox(height: 14),
        AppCard(
          color: kPinkBg,
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.auto_awesome_rounded, color: kDanger),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'AI urgency check: phrases like "as soon as possible" suggest High urgency. You can change it below.',
                  style: TextStyle(fontSize: 13, height: 1.4, color: kInk),
                ),
              ),
            ],
          ),
        ),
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
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FieldLabel('Urgency'),
                  ChipRow(
                    options: const ['Normal', 'High', 'Urgent'],
                    selected: _urgency,
                    onChanged: (v) => setState(() => _urgency = v),
                  ),
                ],
              ),
            ),
          ],
        ),
        const FieldLabel('Purpose'),
        ChipRow(
          options: kPurposes,
          selected: _purpose,
          onChanged: (v) => setState(() => _purpose = v),
        ),
        const SizedBox(height: 8),
        const Text(
          'The app does not decide who is eligible for Zakat. Donors choose after reading your request.',
          style: TextStyle(fontSize: 12.5, height: 1.4, color: kMuted),
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Row(
            children: [
              const Icon(Icons.location_on_rounded, color: kPrimary),
              const SizedBox(width: 10),
              Expanded(
                child: Text('${Session.city}, Block 14',
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700, color: kInk)),
              ),
              TextButton(
                onPressed: () => showMsg(context, 'Location picker is a demo.'),
                child: const Text('Change',
                    style: TextStyle(fontWeight: FontWeight.w800, color: kPrimary)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
