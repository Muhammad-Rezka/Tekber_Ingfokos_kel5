import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';

/// Label + input berbentuk pil untuk form Log in / Sign Up.
class AuthTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction textInputAction;
  final Iterable<String>? autofillHints;

  const AuthTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction = TextInputAction.next,
    this.autofillHints,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late bool _obscure = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final textStyle = TextStyle(
      fontFamily: kFontJakarta,
      color: Colors.white,
      fontSize: 17.4 * s,
      height: 1.26,
    );
    OutlineInputBorder border([Color? color]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(27 * s),
      borderSide: color == null ? BorderSide.none : BorderSide(color: color),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: Text(widget.label, style: textStyle)),
        SizedBox(height: 6 * s),
        Semantics(
          label: widget.label,
          child: TextFormField(
            controller: widget.controller,
            validator: widget.validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            obscureText: _obscure,
            enableSuggestions: !widget.isPassword,
            autocorrect: false,
            keyboardType: widget.keyboardType,
            textCapitalization: widget.textCapitalization,
            textInputAction: widget.textInputAction,
            autofillHints: widget.autofillHints,
            style: textStyle,
            cursorColor: kLime,
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: kButtonFill,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 28 * s,
                vertical: 16.7 * s,
              ),
              border: border(),
              enabledBorder: border(),
              focusedBorder: border(kLime),
              errorBorder: border(kError),
              focusedErrorBorder: border(kError),
              errorStyle: const TextStyle(color: kError),
              suffixIconConstraints: const BoxConstraints(),
              suffixIcon: widget.isPassword ? _toggle(s) : null,
            ),
          ),
        ),
      ],
    );
  }

  Widget _toggle(double s) => Padding(
    padding: EdgeInsets.only(right: 12 * s),
    child: IconButton(
      tooltip: _obscure ? 'Tampilkan password' : 'Sembunyikan password',
      onPressed: () => setState(() => _obscure = !_obscure),
      padding: EdgeInsets.zero,
      constraints: BoxConstraints.tightFor(width: 48 * s, height: 48 * s),
      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: SvgPicture.asset(
        _obscure ? 'assets/icons/eye_show.svg' : 'assets/icons/eye_hide.svg',
        width: 20.5 * s,
        height: 17 * s,
      ),
    ),
  );
}
