import 'package:flutter/material.dart';

import '../../core/theme.dart';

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
          itemCount: foto.length,
          separatorBuilder: (_, _) => SizedBox(width: 11 * s),
          itemBuilder: (_, i) => ClipRRect(
            borderRadius: BorderRadius.circular(kRadiusField * s),
            child: Image.asset(
              foto[i],
              width: c.maxWidth - 46 * s,
              fit: BoxFit.cover,
              semanticLabel: 'Foto kos ${i + 1} dari ${foto.length}',
            ),
          ),
        ),
      ),
    );
  }
}
