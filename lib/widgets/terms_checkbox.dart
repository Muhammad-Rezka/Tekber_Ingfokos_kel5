import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';
import '../core/validators.dart';
import 'belum_tersedia.dart';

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
        final checked = field.value!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Semantics(
                  label: 'Setuju dengan Terms of Service',
                  checked: checked,
                  child: InkWell(
                    key: const Key('terms-checkbox'),
                    onTap: () => field.didChange(!checked),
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
                                  color: field.hasError ? kError : kButtonFill,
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
