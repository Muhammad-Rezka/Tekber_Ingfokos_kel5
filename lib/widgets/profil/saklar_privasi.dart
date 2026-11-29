import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Saklar hijau pada halaman Pengaturan. onChanged null = terkunci.
class SaklarPrivasi extends StatelessWidget {
  const SaklarPrivasi({
    super.key,
    required this.nilai,
    required this.onChanged,
    required this.label,
  });

  final bool nilai;
  final ValueChanged<bool>? onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(11.8 * s);
    final terkunci = onChanged == null;
    return Semantics(
      label: label,
      toggled: nilai,
      enabled: !terkunci,
      child: InkResponse(
        onTap: terkunci ? null : () => onChanged!(!nilai),
        radius: 30 * s,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10 * s),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 49 * s,
            height: 25 * s,
            padding: EdgeInsets.all(2 * s),
            alignment: nilai ? Alignment.centerRight : Alignment.centerLeft,
            foregroundDecoration: terkunci
                ? BoxDecoration(color: kSwitchDisabled, borderRadius: radius)
                : null,
            decoration: BoxDecoration(
              color: nilai ? kLime : kButtonFill,
              borderRadius: radius,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000),
                  offset: Offset(0, 4),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Container(
              width: 21 * s,
              height: 21 * s,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
