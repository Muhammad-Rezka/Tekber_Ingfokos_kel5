import 'package:flutter/material.dart';

import '../../core/theme.dart';

TextStyle _gayaLabel(double s) => TextStyle(
  fontFamily: kFontJakarta,
  color: Colors.white,
  fontSize: 19.5 * s,
  fontWeight: FontWeight.w700,
);

TextStyle _gayaIsi(double s) => TextStyle(
  fontFamily: kFontJakarta,
  color: Colors.white,
  fontSize: 14.8 * s,
  height: 1.2,
);

OutlineInputBorder _garis(double s, Color warna) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(11 * s),
  borderSide: BorderSide(color: warna),
);

class _Berlabel extends StatelessWidget {
  const _Berlabel({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 3 * s),
          child: ExcludeSemantics(child: Text(label, style: _gayaLabel(s))),
        ),
        SizedBox(height: 9 * s),
        child,
      ],
    );
  }
}

/// Kolom isian teks pada Detail Profile.
class KolomTeksProfil extends StatelessWidget {
  const KolomTeksProfil({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return _Berlabel(
      label: label,
      child: Semantics(
        label: label,
        child: TextFormField(
          controller: controller,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          textInputAction: TextInputAction.next,
          style: _gayaIsi(s),
          cursorColor: kLime,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 15 * s,
              vertical: 8 * s,
            ),
            border: _garis(s, kFieldBorder),
            enabledBorder: _garis(s, kFieldBorder),
            focusedBorder: _garis(s, kLime),
            errorBorder: _garis(s, kError),
            focusedErrorBorder: _garis(s, kError),
            errorStyle: const TextStyle(color: kError),
          ),
        ),
      ),
    );
  }
}

/// Kolom yang dibuka dengan ketukan (pilihan atau tanggal).
class KolomPilihProfil extends StatelessWidget {
  const KolomPilihProfil({
    super.key,
    required this.label,
    required this.nilai,
    required this.onTap,
    this.panah = true,
  });

  final String label;
  final String? nilai;
  final VoidCallback onTap;
  final bool panah;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    final radius = BorderRadius.circular(11 * s);
    return _Berlabel(
      label: label,
      child: Semantics(
        button: true,
        label: label,
        value: nilai,
        child: Material(
          color: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: const BorderSide(color: kFieldBorder),
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Container(
              height: 35 * s,
              padding: EdgeInsets.only(left: 15 * s, right: 10 * s),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      nilai ?? 'Pilih',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _gayaIsi(s).copyWith(
                        color: nilai == null ? kMenuText : Colors.white,
                      ),
                    ),
                  ),
                  if (panah)
                    RotatedBox(
                      quarterTurns: 1,
                      child: Text('>', style: _gayaIsi(s)),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Menampilkan daftar pilihan di bawah layar. Hasilnya pilihan baru atau null.
Future<String?> pilihDariDaftar(
  BuildContext context, {
  required String judul,
  required List<String> pilihan,
  String? terpilih,
}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: const Color(0xFF2A2A2A),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Text(
              judul,
              style: const TextStyle(
                fontFamily: kFontJakarta,
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          for (final item in pilihan)
            ListTile(
              title: Text(
                item,
                style: const TextStyle(
                  fontFamily: kFontJakarta,
                  color: Colors.white,
                ),
              ),
              trailing: item == terpilih
                  ? const Icon(Icons.check_rounded, color: kLime)
                  : null,
              onTap: () => Navigator.of(context).pop(item),
            ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
