import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../core/validators.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/back_circle_button.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/glow_background.dart';
import '../widgets/outlined_lime_button.dart';
import '../widgets/social_buttons.dart';
import '../widgets/terms_checkbox.dart';
import 'role_screen.dart';

/// Layar Sign Up. Baru validasi isian; belum membuat akun di Supabase.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const RoleScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 74.9 * s - MediaQuery.paddingOf(context).top;
    return GlowBackground(
      spots: const [
        GlowSpot(Alignment(1.2, -1.07), kOrangeGlow),
        GlowSpot(Alignment(-1.0, 1.08), kBlueGlow),
      ],
      child: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: 340 * s,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: top < 8 ? 8 : top),
                  const BackCircleButton(),
                  SizedBox(height: 19 * s),
                  Text(
                    'Create your\naccount!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 37.4 * s,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 18 * s),
                  AuthTextField(
                    label: 'Full Name',
                    controller: _name,
                    validator: validateName,
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.name],
                  ),
                  SizedBox(height: 10 * s),
                  AuthTextField(
                    label: 'Email',
                    controller: _email,
                    validator: validateEmail,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                  ),
                  SizedBox(height: 10 * s),
                  AuthTextField(
                    label: 'Password',
                    controller: _password,
                    validator: validatePassword,
                    isPassword: true,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.newPassword],
                  ),
                  SizedBox(height: 17 * s),
                  const TermsCheckbox(),
                  SizedBox(height: 16 * s),
                  OutlinedLimeButton(
                    label: 'Create an account',
                    onPressed: _submit,
                    width: 340,
                    height: 48,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: 33 * s),
                  const OrDivider(),
                  SizedBox(height: 37 * s),
                  const SocialButtons(),
                  SizedBox(height: 12 * s),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: _footerStyle(s, Colors.white),
                        ),
                        TextButton(
                          onPressed: () => showBelumTersedia(context, 'Log in'),
                          child: Text('Log in', style: _footerStyle(s, kLime)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24 * s),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _footerStyle(double s, Color color) =>
      TextStyle(fontFamily: kFontJakarta, color: color, fontSize: 14.4 * s);
}
