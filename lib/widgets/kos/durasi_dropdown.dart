import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';
import '../../models/durasi_sewa.dart';
import 'durasi_menu.dart';
import 'kolom_sewa.dart';

class DurasiDropdown extends StatefulWidget {
  const DurasiDropdown({
    super.key,
    required this.terpilih,
    required this.onPilih,
  });

  final DurasiSewa? terpilih;
  final ValueChanged<DurasiSewa> onPilih;

  @override
  State<DurasiDropdown> createState() => _DurasiDropdownState();
}

class _DurasiDropdownState extends State<DurasiDropdown> {
  final _menu = MenuController();

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return MenuAnchor(
      controller: _menu,
      style: const MenuStyle(
        padding: WidgetStatePropertyAll(EdgeInsets.zero),
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        elevation: WidgetStatePropertyAll(0),
      ),
      menuChildren: [
        DurasiMenu(
          width: 120 * s,
          onTutup: _menu.close,
          onPilih: (durasi) {
            _menu.close();
            widget.onPilih(durasi);
          },
        ),
      ],
      child: KolomSewa(
        key: const Key('kolom-durasi'),
        teks: widget.terpilih?.label ?? 'Per-Bulan',
        width: 91,
        onTap: () => _menu.isOpen ? _menu.close() : _menu.open(),
        ikon: RotatedBox(
          // Aset Figma menghadap kiri.
          quarterTurns: 3,
          child: SvgPicture.asset(
            'assets/icons/kos/chevron_down.svg',
            width: 13 * s,
          ),
        ),
      ),
    );
  }
}
