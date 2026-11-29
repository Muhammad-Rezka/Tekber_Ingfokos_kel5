import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'support/supabase_palsu.dart';

/// Dijalankan Flutter sebelum tiap file tes.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await server.pasang();
  setUp(server.reset);
  await testMain();
}
