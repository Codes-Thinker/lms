import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive.dart';
import '../../providers/auth_provider.dart';
import '../../providers/ui_provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String? email;

  const ResetPasswordScreen({super.key, this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  late final TextEditingController _email;
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: widget.email ?? '');
  }

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ui = context.read<UiProvider>();
    final email = _email.text.trim().toLowerCase();
    final code = _code.text.trim();
    final pass = _password.text.trim();
    final confirm = _confirm.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      ui.showSnack('Enter your email', tone: AppSnackTone.error);
      return;
    }
    if (code.length < 6) {
      ui.showSnack('Enter the 6-digit code from email', tone: AppSnackTone.error);
      return;
    }
    if (pass.length < 8 ||
        !RegExp(r'[A-Za-z]').hasMatch(pass) ||
        !RegExp(r'\d').hasMatch(pass)) {
      ui.showSnack(
        'Password must be 8+ characters with letters and numbers',
        tone: AppSnackTone.error,
      );
      return;
    }
    if (pass != confirm) {
      ui.showSnack('Passwords do not match', tone: AppSnackTone.error);
      return;
    }

    setState(() => _busy = true);
    final result = await context.read<AuthProvider>().resetPasswordWithCode(
          email: email,
          code: code,
          password: pass,
        );
    if (!mounted) return;
    setState(() => _busy = false);
    ui.showSnack(
      result.message,
      tone: result.ok ? AppSnackTone.success : AppSnackTone.error,
    );
    if (result.ok) {
      Navigator.of(context).popUntil((r) => r.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pad = AppResponsive.pagePad(context);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Set new password'),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(pad, 12, pad, 32),
        children: [
          const Text(
            'Check your email for the 6-digit code, then choose a new password.',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 14,
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 18),
          _label('Email'),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: _dec(hint: 'you@gmail.com', icon: CupertinoIcons.mail),
          ),
          const SizedBox(height: 14),
          _label('Reset code'),
          TextField(
            controller: _code,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
            decoration: _dec(hint: '6-digit code', icon: CupertinoIcons.lock_shield),
          ),
          const SizedBox(height: 14),
          _label('New password'),
          TextField(
            controller: _password,
            obscureText: _obscure,
            decoration: _dec(
              hint: 'Min 8 chars, letters + numbers',
              icon: CupertinoIcons.lock,
              suffix: IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
                  size: 20,
                  color: AppColors.muted,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          _label('Confirm password'),
          TextField(
            controller: _confirm,
            obscureText: _obscure,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _busy ? null : _submit(),
            decoration: _dec(hint: 'Repeat new password', icon: CupertinoIcons.lock),
          ),
          const SizedBox(height: 22),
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
                  : const Text('Update password'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13,
            color: AppColors.ink,
          ),
        ),
      );

  InputDecoration _dec({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, size: 20),
      suffixIcon: suffix,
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
    );
  }
}
