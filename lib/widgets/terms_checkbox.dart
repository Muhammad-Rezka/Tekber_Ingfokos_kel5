import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../core/validators.dart';
import 'belum_tersedia.dart';
import 'lime_checkbox.dart';

/// Checkbox persetujuan Terms of Service, wajib dicentang di dalam [Form].
class TermsCheckbox extends StatelessWidget {
  const TermsCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final style = TextStyle(
      fontFamily: kFontJakarta,
      color: const Color(0xFFD5D5D5),
      fontSize: 14.4 * s,
    );
    return FormField<bool>(
      initialValue: false,
      validator: validateAgreement,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                LimeCheckBox(
                  key: const Key('terms-checkbox'),
                  checked: field.value!,
                  onChanged: field.didChange,
                  hasError: field.hasError,
                  semanticLabel: 'Setuju dengan Terms of Service',
                ),
                Expanded(
                  child: Wrap(
                    spacing: 8 * s,
                    children: [
                      Text('I agree to the', style: style),
                      InkWell(
                        onTap: () =>
                            showBelumTersedia(context, 'Terms of Service'),
                        child: Text(
                          'Terms of Service',
                          style: style.copyWith(
                            color: kLime,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (field.hasError)
              Text(
                field.errorText!,
                style: const TextStyle(color: kError, fontSize: 12),
              ),
          ],
        );
      },
    );
  }
}
