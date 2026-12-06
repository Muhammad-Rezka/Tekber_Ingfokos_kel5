import 'package:flutter/material.dart';

/// Isi ulasan: bintang 1-5 dan teks. Menutup dengan (rating, isi) atau null.
class FormUlasanDialog extends StatefulWidget {
  const FormUlasanDialog({super.key, this.rating, this.isi = ''});

  final int? rating;
  final String isi;

  @override
  State<FormUlasanDialog> createState() => _FormUlasanDialogState();
}

class _FormUlasanDialogState extends State<FormUlasanDialog> {
  late int? _rating = widget.rating;
  late final _isi = TextEditingController(text: widget.isi);

  @override
  void dispose() {
    _isi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lengkap = _rating != null && _isi.text.trim().isNotEmpty;
    return AlertDialog(
      title: Text(widget.rating == null ? 'Tulis ulasan' : 'Ubah ulasan'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= 5; i++)
                IconButton(
                  key: Key('bintang-$i'),
                  tooltip: '$i bintang',
                  onPressed: () => setState(() => _rating = i),
                  icon: Icon(
                    i <= (_rating ?? 0) ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                  ),
                ),
            ],
          ),
          TextField(
            controller: _isi,
            maxLines: 4,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(hintText: 'Ceritakan pengalamanmu'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: lengkap
              ? () => Navigator.of(context).pop((_rating!, _isi.text.trim()))
              : null,
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
