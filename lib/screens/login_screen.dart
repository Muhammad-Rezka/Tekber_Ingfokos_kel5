import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../core/validators.dart';
import '../data/auth_repository.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/back_circle_button.dart';
import '../widgets/belum_tersedia.dart';
import '../widgets/glow_background.dart';
import '../widgets/lime_checkbox.dart';
import '../widgets/outlined_lime_button.dart';
import '../widgets/social_buttons.dart';
import 'main_screen.dart';
import 'sign_up_screen.dart';

/// Layar Log in dengan email dan password.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _rememberMe = false;
  bool _memproses = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_memproses || !_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _memproses = true);
    try {
      await const AuthRepository().masuk(_email.text.trim(), _password.text);
    } on Exception catch (galat) {
      if (!mounted) return;
      setState(() => _memproses = false);
      tampilkanPesan(context, pesanGalat(galat));
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    // Jarak di Figma diukur dari tepi atas layar, termasuk status bar.
    final top = 74.9 * s - MediaQuery.paddingOf(context).top;
    final smallStyle = TextStyle(
      fontFamily: kFontJakarta,
      color: const Color(0xFFD5D5D5),
      fontSize: 14.4 * s,
    );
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
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: top < 8 ? 8 : top),
                    const BackCircleButton(),
                    SizedBox(height: 50 * s),
                    Text(
                      'Welcome Back\nto Ingfokos!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 37.4 * s,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: 46 * s),
                    AuthTextField(
                      label: 'Email',
                      controller: _email,
                      validator: validateEmail,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                    ),
                    SizedBox(height: 16 * s),
                    AuthTextField(
                      label: 'Password',
                      controller: _password,
                      validator: validatePassword,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                    ),
                    SizedBox(height: 8 * s),
                    Row(
                      children: [
                        LimeCheckBox(
                          key: const Key('remember-me'),
                          checked: _rememberMe,
                          onChanged: (v) => setState(() => _rememberMe = v),
                          semanticLabel: 'Remember me',
                        ),
                        Expanded(child: Text('Remember me', style: smallStyle)),
                        Flexible(
                          child: InkWell(
                            onTap: () =>
                                showBelumTersedia(context, 'Lupa password'),
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 12 * s),
                              child: Text(
                                'Forgot Password?',
                                textAlign: TextAlign.end,
                                style: smallStyle.copyWith(color: kLime),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 28 * s),
                    OutlinedLimeButton(
                      label: _memproses ? 'Memproses...' : 'Log in',
                      onPressed: _submit,
                      width: 340,
                      height: 48,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: 36 * s),
                    const OrDivider(),
                    SizedBox(height: 38 * s),
                    const SocialButtons(),
                    SizedBox(height: 8 * s),
                    AuthFooterLink(
                      question: "Don't have an account?",
                      action: 'Create an account',
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      ),
                    ),
                    SizedBox(height: 24 * s),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
