import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Baris bawah form, mis. "Don't have an account? Create an account".
class AuthFooterLink extends StatelessWidget {
  final String question;
  final String action;
  final VoidCallback onPressed;

  const AuthFooterLink({
    super.key,
    required this.question,
    required this.action,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    TextStyle style(Color color) =>
        TextStyle(fontFamily: kFontJakarta, color: color, fontSize: 14.4 * s);
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(question, style: style(Colors.white)),
          TextButton(
            onPressed: onPressed,
            child: Text(action, style: style(kLime)),
          ),
        ],
      ),
    );
  }
}
