import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';

/// Kotak centang bergaya Ingfokos (kotak abu-abu, centang hijau lime).
/// Dipakai untuk "Remember me" dan persetujuan Terms of Service.
class LimeCheckBox extends StatelessWidget {
  final bool checked;
  final ValueChanged<bool> onChanged;
  final String semanticLabel;
  final bool hasError;

  const LimeCheckBox({
    super.key,
    required this.checked,
    required this.onChanged,
    required this.semanticLabel,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Semantics(
      label: semanticLabel,
      checked: checked,
      child: InkWell(
        onTap: () => onChanged(!checked),
        child: SizedBox(
          width: 39 * s,
          height: 44 * s,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 11 * s,
                child: Container(
                  width: 21.6 * s,
                  height: 21.6 * s,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: hasError ? kError : kButtonFill,
                      width: 1.25 * s,
                    ),
                    borderRadius: BorderRadius.circular(5.4 * s),
                  ),
                ),
              ),
              if (checked)
                Positioned(
                  left: 0,
                  top: 0,
                  child: SvgPicture.asset(
                    'assets/icons/checkbox_checked.svg',
                    width: 25.6 * s,
                    height: 26 * s,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
