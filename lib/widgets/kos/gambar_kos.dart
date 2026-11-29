import 'package:flutter/material.dart';

/// Foto kos dari aset aplikasi atau URL, dengan pengganti jika tidak ada.
class GambarKos extends StatelessWidget {
  const GambarKos(this.sumber, {super.key, this.width, this.semanticLabel});

  /// null jika kos belum punya foto.
  final String? sumber;
  final double? width;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final pengganti = Container(
      width: width,
      color: Colors.white12,
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: Colors.white54,
      ),
    );
    final path = sumber;
    if (path == null) return pengganti;
    return Image(
      image: path.startsWith('http') ? NetworkImage(path) : AssetImage(path),
      width: width,
      fit: BoxFit.cover,
      semanticLabel: semanticLabel,
      errorBuilder: (_, _, _) => pengganti,
    );
  }
}
