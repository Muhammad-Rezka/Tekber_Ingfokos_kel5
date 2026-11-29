import 'package:flutter/material.dart';

import '../../core/theme.dart';
import 'gambar_kos.dart';

/// Foto kos yang bisa digeser ke samping.
class FotoKos extends StatelessWidget {
  const FotoKos({super.key, required this.foto});

  final List<String> foto;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    return SizedBox(
      height: 222 * s,
      child: LayoutBuilder(
        builder: (context, c) => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 23 * s),
          // Tanpa foto tetap tampil satu gambar pengganti.
          itemCount: foto.isEmpty ? 1 : foto.length,
          separatorBuilder: (_, _) => SizedBox(width: 11 * s),
          itemBuilder: (_, i) => ClipRRect(
            borderRadius: BorderRadius.circular(kRadiusField * s),
            child: GambarKos(
              foto.elementAtOrNull(i),
              width: c.maxWidth - 46 * s,
              semanticLabel: 'Foto kos ${i + 1} dari ${foto.length}',
            ),
          ),
        ),
      ),
    );
  }
}
