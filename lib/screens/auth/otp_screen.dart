import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../widgets/common.dart';
import 'verify_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.contact});

  final String contact;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _len = 6;
  final _code = TextEditingController();
  final _focus = FocusNode();
  Timer? _timer;
  int _seconds = 30;
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_seconds <= 1) {
        t.cancel();
        setState(() => _seconds = 0);
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _verify() {
    if (_code.text.length != _len || _checking) return;
    setState(() => _checking = true);
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => VerifyScreen(phone: widget.contact)));
    });
  }

  Widget _box(int i) {
    final text = _code.text;
    final ch = i < text.length ? text[i] : '';
    final active = i == text.length;
    return Container(
      width: 46,
      height: 58,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: active ? kPrimary : kBorder, width: active ? 1.8 : 1),
        boxShadow: kShadow,
      ),
      child: Text(ch,
          style: const TextStyle(
              fontSize: 24, fontWeight: FontWeight.w800, color: kInk)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final complete = _code.text.length == _len;
    return PageScaffold(
      title: 'Verify contact',
      bottom: BigButton(
        label: _checking ? 'Checking...' : 'Verify',
        icon: Icons.verified_rounded,
        onTap: (complete && !_checking) ? _verify : null,
      ),
      children: [
        const StepBar(current: 1),
        Center(
          child: Container(
            width: 84,
            height: 84,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: kGradient,
              borderRadius: BorderRadius.circular(28),
              boxShadow: kShadow,
            ),
            child: const Icon(Icons.phone_iphone_rounded,
                color: Colors.white, size: 38),
          ),
        ),
        const SizedBox(height: 22),
        const Text('Enter the 6-digit code',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 26, fontWeight: FontWeight.w800, color: kDark)),
        const SizedBox(height: 8),
        Text('We sent a code to ${widget.contact}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14.5, height: 1.4, color: kMuted)),
        const SizedBox(height: 26),
        GestureDetector(
          onTap: () => _focus.requestFocus(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [for (var i = 0; i < _len; i++) _box(i)],
          ),
        ),
        // Hidden text field that receives the digits.
        Opacity(
          opacity: 0,
          child: SizedBox(
            height: 1,
            child: TextField(
              controller: _code,
              focusNode: _focus,
              autofocus: true,
              keyboardType: TextInputType.number,
              maxLength: _len,
              onChanged: (v) {
                setState(() {});
                if (v.length == _len) _verify();
              },
              decoration: const InputDecoration(counterText: '', border: InputBorder.none),
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text('Demo: any 6 digits will work.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: kMuted)),
        const SizedBox(height: 10),
        Center(
          child: _seconds > 0
              ? Text(
                  'Resend code in 0:${_seconds.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 14, color: kMuted))
              : TextButton(
                  onPressed: () {
                    setState(_startTimer);
                    showMsg(context, 'A new code was sent (demo).');
                  },
                  child: const Text('Resend code',
                      style: TextStyle(fontWeight: FontWeight.w700, color: kPrimary)),
                ),
        ),
      ],
    );
  }
}
