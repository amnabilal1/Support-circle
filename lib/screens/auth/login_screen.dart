import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../core/models.dart';
import '../../core/navigation.dart';
import '../../widgets/common.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.role, this.startAsSignUp = false});

  final UserRole role;
  final bool startAsSignUp;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _contact = TextEditingController();
  final _city = TextEditingController(text: 'Sahiwal');
  final _pass = TextEditingController();
  late bool _signUp = widget.role != UserRole.admin && widget.startAsSignUp;
  bool _hide = true;
  bool _terms = false;

  bool get _isAdmin => widget.role == UserRole.admin;
  bool get _isSignUp => _signUp && !_isAdmin;

  @override
  void dispose() {
    _name.dispose();
    _contact.dispose();
    _city.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    if (_isSignUp) {
      if (!_terms) {
        showMsg(context, 'Please accept the Terms to create your account.');
        return;
      }
      final contact = _contact.text.trim();
      Session.start(widget.role,
          userName: _name.text, city: _city.text, phone: contact);
      push(context, OtpScreen(contact: contact));
    } else {
      Session.start(widget.role);
      openHome(context);
    }
  }

  Widget _tab(String label, bool on, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: on ? kShadow : null,
          ),
          child: Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w800, color: on ? kPrimary : kMuted)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orgName = widget.role == UserRole.organization;
    return PageScaffold(
      title: _isAdmin ? 'Administrator' : roleLabel(widget.role),
      children: [
        Text(
          _isAdmin
              ? 'Sign in'
              : (_isSignUp ? 'Create your account' : 'Welcome back'),
          style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: kDark,
              letterSpacing: -0.4),
        ),
        const SizedBox(height: 6),
        Text(
          _isAdmin
              ? 'Review verifications and reports.'
              : (_isSignUp
                  ? 'Join as a ${roleLabel(widget.role).toLowerCase()} and start helping people nearby.'
                  : 'Log in to continue where you left off.'),
          style: const TextStyle(fontSize: 15, height: 1.4, color: kMuted),
        ),
        const SizedBox(height: 18),
        if (!_isAdmin)
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
                color: kSoft, borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                _tab('Log in', !_signUp, () => setState(() => _signUp = false)),
                _tab('Sign up', _signUp, () => setState(() => _signUp = true)),
              ],
            ),
          ),
        Form(
          key: _form,
          child: Column(
            children: [
              if (_isSignUp) ...[
                const SizedBox(height: 18),
                TextFormField(
                  controller: _name,
                  decoration: fieldDecoration(
                      orgName ? 'Organization name' : 'Full name',
                      icon: orgName ? Icons.apartment_rounded : Icons.person_rounded),
                  validator: (v) => (v == null || v.trim().length < 2)
                      ? 'Please enter your name'
                      : null,
                ),
              ],
              const SizedBox(height: 14),
              TextFormField(
                controller: _contact,
                keyboardType: TextInputType.emailAddress,
                decoration: fieldDecoration(
                    _isAdmin ? 'Email' : 'Email or phone',
                    icon: Icons.mail_rounded),
                validator: (v) => (v == null || v.trim().length < 5)
                    ? 'Enter your email or phone'
                    : null,
              ),
              if (_isSignUp) ...[
                const SizedBox(height: 14),
                TextFormField(
                  controller: _city,
                  decoration: fieldDecoration('City',
                      icon: Icons.location_on_rounded),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Enter your city'
                      : null,
                ),
              ],
              const SizedBox(height: 14),
              TextFormField(
                controller: _pass,
                obscureText: _hide,
                decoration: fieldDecoration('Password', icon: Icons.lock_rounded)
                    .copyWith(
                  suffixIcon: TextButton(
                    onPressed: () => setState(() => _hide = !_hide),
                    child: Text(_hide ? 'Show' : 'Hide',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, color: kPrimary)),
                  ),
                ),
                validator: (v) =>
                    (v == null || v.length < 6) ? 'At least 6 characters' : null,
              ),
              if (_isSignUp) ...[
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: _terms,
                      activeColor: kPrimary,
                      onChanged: (v) => setState(() => _terms = v ?? false),
                    ),
                    const Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text(
                          'I agree to the Terms and the Privacy Policy. My data is only used to run donations.',
                          style: TextStyle(fontSize: 12.5, height: 1.4, color: kMuted),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (!_isSignUp && !_isAdmin)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () =>
                        showMsg(context, 'A reset link would be sent (demo).'),
                    child: const Text('Forgot password?',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, color: kPrimary)),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        BigButton(
          label: _isSignUp ? 'Create account' : 'Log in',
          onTap: _submit,
        ),
      ],
    );
  }
}
