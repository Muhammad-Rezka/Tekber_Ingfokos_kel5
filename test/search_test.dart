import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tekber_pertama/data/kos_repository.dart';
import 'package:tekber_pertama/models/filter_kos.dart';
import 'package:tekber_pertama/models/kos.dart';
import 'package:tekber_pertama/screens/main_screen.dart';

void main() {
  const repo = KosRepository();

  test('pencarian mencocokkan awal kata', () async {
    expect((await repo.cari('ui')).length, 3);
    expect(await repo.cari('tidak ada'), isEmpty);
  });

  test('filter bisa dikombinasikan', () async {
    final hasil = await repo.cari(
      'ITS',
      const FilterKos(
        jenis: JenisKos.putri,
        fasilitas: {'K. Mandi Dalam'},
        hargaMaks: 2000000,
      ),
    );
    expect(hasil.map((k) => k.id), ['omah-bunda']);
  });

  for (final ukuran in const [Size(320, 568), Size(440, 956)]) {
    testWidgets('alur Search di layar ${ukuran.width.toInt()}', (tester) async {
      tester.view.physicalSize = ukuran;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MaterialApp(home: MainScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('nav-Search')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.ensureVisible(find.text('ITS'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ITS'));
      await tester.pumpAndSettle();
      expect(find.text('Ditemukan 8 Kecocokan'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Kembali'));
      await tester.pumpAndSettle();
      expect(find.text('Pencarian popular'), findsOneWidget);
    });
  }
}
