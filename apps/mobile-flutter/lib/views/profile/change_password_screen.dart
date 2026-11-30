import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive.dart';
import '../../providers/auth_provider.dart';
import '../../providers/ui_provider.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  bool _obscure = true;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ui = context.read<UiProvider>();
    final current = _current.text.trim();
    final next = _next.text.trim();
    final confirm = _confirm.text.trim();

    if (current.length < 8) {
      ui.showSnack('Enter your current password', tone: AppSnackTone.error);
      return;
    }
    if (next.length < 8 ||
        !RegExp(r'[A-Za-z]').hasMatch(next) ||
        !RegExp(r'\d').hasMatch(next)) {
      ui.showSnack(
        'New password must be 8+ characters with letters and numbers',
        tone: AppSnackTone.error,
      );
      return;
    }
    if (next != confirm) {
      ui.showSnack('New passwords do not match', tone: AppSnackTone.error);
      return;
    }
    if (current == next) {
      ui.showSnack(
        'New password must be different from the current one',
        tone: AppSnackTone.error,
      );
      return;
    }

    setState(() => _busy = true);
    final result = await context.read<AuthProvider>().changePassword(
          currentPassword: current,
          newPassword: next,
        );
    if (!mounted) return;
    setState(() => _busy = false);
    ui.showSnack(
      result.message,
      tone: result.ok ? AppSnackTone.success : AppSnackTone.error,
    );
    if (result.ok) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final pad = AppResponsive.pagePad(context);
    final email = context.watch<AuthProvider>().user?.email ?? '';

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Change password'),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(pad, 12, pad, 32),
        children: [
          Text(
            email.isEmpty
                ? 'Enter your current password, then choose a new one. Your old password is never shown — only verified.'
                : 'Signed in as $email.\nEnter your current password, then choose a new one. The current password is never displayed — only checked.',
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 14,
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 18),
          _label('Current password'),
          TextField(
            controller: _current,
            obscureText: _obscure,
            decoration: _dec(
              hint: 'Current password',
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
          _label('New password'),
          TextField(
            controller: _next,
            obscureText: _obscure,
            decoration: _dec(
              hint: 'Min 8 chars, letters + numbers',
              icon: CupertinoIcons.lock_rotation,
            ),
          ),
          const SizedBox(height: 14),
          _label('Confirm new password'),
          TextField(
            controller: _confirm,
            obscureText: _obscure,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _busy ? null : _submit(),
            decoration: _dec(
              hint: 'Repeat new password',
              icon: CupertinoIcons.lock,
            ),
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
                  : const Text('Save new password'),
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
