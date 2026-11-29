import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Tab Kampus, Area, dan Stasiun & Halte.
class TabKategori extends StatelessWidget {
  const TabKategori({
    super.key,
    required this.judul,
    required this.index,
    required this.onPilih,
  });

  final List<String> judul;
  final int index;
  final ValueChanged<int> onPilih;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return Row(
      children: [
        for (final (i, teks) in judul.indexed)
          Expanded(
            child: Semantics(
              button: true,
              selected: i == index,
              child: InkWell(
                onTap: () => onPilih(i),
                child: Container(
                  height: 49 * s,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: i == index ? kLime : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      teks,
                      style: TextStyle(
                        color: i == index ? kLime : Colors.white,
                        fontFamily: kFontJakarta,
                        fontSize: 15 * s,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
