import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_motion.dart';
import '../../core/responsive.dart';
import '../../providers/auth_provider.dart';
import '../../providers/ui_provider.dart';
import 'reset_password_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final String? initialEmail;

  const ForgotPasswordScreen({super.key, this.initialEmail});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final TextEditingController _email;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: widget.initialEmail ?? '');
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _email.text.trim().toLowerCase();
    final ui = context.read<UiProvider>();
    if (email.isEmpty || !email.contains('@')) {
      ui.showSnack('Enter a valid email address', tone: AppSnackTone.error);
      return;
    }
    setState(() => _busy = true);
    final result =
        await context.read<AuthProvider>().requestPasswordReset(email);
    if (!mounted) return;
    setState(() => _busy = false);
    ui.showSnack(
      result.message,
      tone: result.ok ? AppSnackTone.success : AppSnackTone.error,
    );
    if (!result.ok) return;
    Navigator.of(context).pushReplacement(
      AppMotion.fadeSlide(ResetPasswordScreen(email: email)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pad = AppResponsive.pagePad(context);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Forgot password'),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(pad, 12, pad, 32),
        children: [
          const Text(
            'Enter your LMS email. We will send a 6-digit reset code to your inbox (Gmail / official mail).',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 14,
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Email',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _busy ? null : _submit(),
            autofillHints: const [AutofillHints.email],
            decoration: InputDecoration(
              hintText: 'you@gmail.com',
              prefixIcon: const Icon(CupertinoIcons.mail, size: 20),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.line),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.line),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.blue, width: 1.4),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            width: double.infinity,
            child: FilledButton(
              onPressed: _busy ? null : _submit,
              child: _busy
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Send reset code'),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: _busy
                ? null
                : () {
                    final email = _email.text.trim().toLowerCase();
                    Navigator.of(context).push(
                      AppMotion.fadeSlide(
                        ResetPasswordScreen(email: email.isEmpty ? null : email),
                      ),
                    );
                  },
            child: const Text('I already have a code'),
          ),
        ],
      ),
    );
  }
}
