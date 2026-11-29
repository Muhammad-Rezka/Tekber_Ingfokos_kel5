import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final server = SupabasePalsu();

/// Server Supabase tiruan di memori, supaya tes tidak butuh internet.
/// Kode aplikasi tetap memakai klien Supabase yang asli.
class SupabasePalsu {
  static const _idPengguna = '00000000-0000-0000-0000-00000000000a';

  late List<Map<String, dynamic>> kos;

  /// null: akun belum punya baris profil.
  Map<String, dynamic>? profil;

  /// true: semua permintaan dibalas galat server.
  bool rusak = false;

  /// Kode galat untuk Log in dan Sign Up.
  String? galatAuth;
  bool perluKonfirmasi = false;
  bool emailSudahAda = false;

  final permintaan = <http.Request>[];

  Future<void> pasang() => Supabase.initialize(
    url: 'http://supabase.test',
    publishableKey: 'sb_publishable_tes',
    httpClient: MockClient((r) async {
      final balasan = _tangani(r);
      // Klien database membaca permintaan asal dari balasan.
      return http.Response(
        balasan.body,
        balasan.statusCode,
        headers: balasan.headers,
        request: r,
      );
    }),
    authOptions: FlutterAuthClientOptions(
      autoRefreshToken: false,
      detectSessionInUri: false,
      persistSession: false,
      pkceAsyncStorage: _Memori(),
    ),
  );

  /// Kembali ke data awal dalam keadaan sudah masuk.
  Future<void> reset() async {
    kos = List<Map<String, dynamic>>.from(
      jsonDecode(File('test/support/kos.json').readAsStringSync()) as List,
    );
    profil = {
      'id': _idPengguna,
      'nama_lengkap': 'Kelompok 4',
      'email': 'kelompok4@gmail.com',
      'jenis_kelamin': 'Perempuan',
      'tanggal_lahir': '2005-08-19',
      'pekerjaan': 'Mahasiswa',
      'nama_kampus': 'Universitas Airlangga',
      'status': 'Belum Kawin',
      'kontak_darurat': '082212345678',
      'foto_url': null,
      'tampil_data_diri': true,
      'tampil_aktivitas': true,
      'tampil_pencarian': true,
    };
    rusak = perluKonfirmasi = emailSudahAda = false;
    galatAuth = null;
    await Supabase.instance.client.auth.signInWithPassword(
      email: 'kelompok4@gmail.com',
      password: '12345678',
    );
    permintaan.clear();
  }

  http.Response _tangani(http.Request r) {
    permintaan.add(r);
    if (rusak) return _json({'message': 'rusak', 'code': 'XX000'}, 500);
    switch (r.url.path) {
      case '/auth/v1/token':
      case '/auth/v1/signup':
        final kode = galatAuth;
        if (kode != null) return _json({'error_code': kode, 'msg': kode}, 400);
        if (r.url.path.endsWith('signup')) {
          if (emailSudahAda) return _json(_pengguna(identitas: false));
          if (perluKonfirmasi) return _json(_pengguna());
        }
        return _json(_sesi());
      case '/auth/v1/logout':
        return http.Response('', 204);
      case '/rest/v1/kos':
        final id = r.url.queryParameters['id']?.replaceFirst('eq.', '');
        return _json([
          for (final baris in kos)
            if (id == null || baris['id'] == id) baris,
        ]);
      case '/rest/v1/profil':
        final baris = profil;
        if (r.method == 'PATCH' && baris != null) {
          baris.addAll(jsonDecode(r.body) as Map<String, dynamic>);
        }
        final tunggal = r.headers['Accept']?.contains('pgrst.object') ?? false;
        if (!tunggal) return _json([?baris]);
        return baris == null
            ? _json({'code': 'PGRST116', 'message': '0 rows'}, 406)
            : _json(baris);
    }
    return _json({'message': 'tidak dikenal'}, 404);
  }

  Map<String, dynamic> _pengguna({bool identitas = true}) => {
    'id': _idPengguna,
    'aud': 'authenticated',
    'email': 'kelompok4@gmail.com',
    'app_metadata': <String, dynamic>{},
    'user_metadata': <String, dynamic>{},
    'created_at': '2026-01-01T00:00:00Z',
    'identities': [
      if (identitas)
        {
          'id': '1',
          'user_id': _idPengguna,
          'identity_id': '1',
          'provider': 'email',
        },
    ],
  };

  Map<String, dynamic> _sesi() {
    String bagian(Object isi) =>
        base64Url.encode(utf8.encode(jsonEncode(isi))).replaceAll('=', '');
    final token = [
      bagian({'alg': 'HS256', 'typ': 'JWT'}),
      bagian({'sub': _idPengguna, 'exp': 4102444800}),
      'tanda',
    ].join('.');
    return {
      'access_token': token,
      'token_type': 'bearer',
      'expires_in': 3600,
      'refresh_token': 'segar',
      'user': _pengguna(),
    };
  }

  http.Response _json(Object isi, [int status = 200]) => http.Response(
    jsonEncode(isi),
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );
}

class _Memori extends GotrueAsyncStorage {
  final _isi = <String, String>{};

  @override
  Future<String?> getItem({required String key}) async => _isi[key];

  @override
  Future<void> setItem({required String key, required String value}) async =>
      _isi[key] = value;

  @override
  Future<void> removeItem({required String key}) async => _isi.remove(key);
}
