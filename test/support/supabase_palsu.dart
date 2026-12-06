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

  /// Tabel dari migrasi_crud.sql, dengan perilaku REST sederhana.
  late Map<String, List<Map<String, dynamic>>> tabel;

  /// Hasil fungsi penghuni_terverifikasi; juga syarat RLS tambah ulasan.
  bool penghuni = false;
  int _nomor = 0;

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
    tabel = {
      'fasilitas': [
        for (final (nama, kategori) in [
          ('AC', 'kamar'),
          ('Meja', 'kamar'),
          ('Kursi', 'kamar'),
          ('K. Mandi Dalam', 'kamar_mandi'),
          ('Dapur', 'bersama'),
        ])
          {'id': 'f-$nama', 'nama': nama, 'kategori': kategori},
      ],
      'kabar_kos': [
        {
          'id': 'k1',
          'kos_id': 'omah-bunda',
          'isi': 'Wi-Fi sedang diperbaiki',
          'created_at': '2026-12-01T08:00:00Z',
        },
        {
          'id': 'k2',
          'kos_id': 'omah-bunda',
          'isi': 'Renovasi dapur selesai',
          'created_at': '2026-12-03T08:00:00Z',
        },
        {
          'id': 'k3',
          'kos_id': 'kos-lain',
          'isi': 'Bukan kabar omah-bunda',
          'created_at': '2026-12-02T08:00:00Z',
        },
      ],
      'ulasan': [],
      'preferensi_pengguna': [],
      'preferensi_fasilitas': [],
      'pengajuan_sewa': [],
    };
    penghuni = false;
    _nomor = 0;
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
            if (id == null || baris['id'] == id) _denganRelasi(baris),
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
      case '/rest/v1/rpc/penghuni_terverifikasi':
        return _json(penghuni);
    }
    final nama = r.url.path.replaceFirst('/rest/v1/', '');
    if (tabel.containsKey(nama)) return _tabel(nama, r);
    return _json({'message': 'tidak dikenal'}, 404);
  }

  /// Fixture menyimpan foto dan fasilitas sebagai array; database asli
  /// mengembalikannya sebagai relasi kos_foto dan kos_fasilitas.
  Map<String, dynamic> _denganRelasi(Map<String, dynamic>? baris) {
    if (baris == null) return {};
    Map<String, dynamic> fasilitas(String nama, String kategori) => {
      'fasilitas': {'nama': nama, 'kategori': kategori},
    };
    return {
      ...baris,
      'kos_foto': [
        for (final (i, url) in (baris['foto'] as List).indexed)
          {'url': url, 'urutan': i},
      ],
      'kos_fasilitas': [
        for (final n in baris['fasilitas_kamar'] as List)
          fasilitas(n as String, 'kamar'),
        for (final n in baris['fasilitas_kamar_mandi'] as List)
          fasilitas(n as String, 'kamar_mandi'),
      ],
    };
  }

  /// Filter eq. dan in. dari query PostgREST; parameter lain diabaikan.
  bool _cocok(http.Request r, Map<String, dynamic> baris) =>
      r.url.queryParameters.entries.every((e) {
        final v = e.value;
        if (v.startsWith('eq.')) return '${baris[e.key]}' == v.substring(3);
        if (v.startsWith('in.(')) {
          final isi = v.substring(4, v.length - 1).split(',');
          return isi.map((s) => s.replaceAll('"', '')).contains(baris[e.key]);
        }
        return true;
      });

  http.Response _tabel(String nama, http.Request r) {
    final semua = tabel[nama]!;
    final sekarang = DateTime.now().toUtc().toIso8601String();
    var hasil = <Map<String, dynamic>>[];
    switch (r.method) {
      case 'POST':
        // RLS: hanya penghuni terverifikasi yang boleh menambah ulasan.
        if (nama == 'ulasan' && !penghuni) {
          return _json({
            'code': '42501',
            'message': 'new row violates row-level security policy',
          }, 403);
        }
        final isi = jsonDecode(r.body);
        final konflik = r.url.queryParameters['on_conflict'];
        for (final m in isi is List ? isi : [isi]) {
          final baru = Map<String, dynamic>.from(m as Map);
          if (nama == 'pengajuan_sewa') {
            baru['user_id'] ??= _idPengguna;
            baru['status'] ??= 'menunggu';
            baru['created_at'] = sekarang;
          }
          if (nama == 'ulasan' || nama == 'preferensi_pengguna') {
            baru['user_id'] ??= _idPengguna;
          }
          final lama = konflik == null
              ? null
              : semua.where((b) => b[konflik] == baru[konflik]).firstOrNull;
          if (lama != null) {
            lama.addAll(baru);
            hasil.add(lama);
            continue;
          }
          baru['id'] ??= 'id-${++_nomor}';
          if (nama == 'ulasan') {
            baru['nama_penulis'] = profil?['nama_lengkap'];
            baru['created_at'] = baru['updated_at'] = sekarang;
          }
          semua.add(baru);
          hasil.add(baru);
        }
      case 'PATCH':
        hasil = semua.where((b) => _cocok(r, b)).toList();
        for (final b in hasil) {
          b.addAll(jsonDecode(r.body) as Map<String, dynamic>);
          if (nama == 'ulasan') b['updated_at'] = sekarang;
        }
      case 'DELETE':
        hasil = semua.where((b) => _cocok(r, b)).toList();
        semua.removeWhere((b) => _cocok(r, b));
        if (nama == 'preferensi_pengguna') {
          final id = {for (final b in hasil) b['id']};
          tabel['preferensi_fasilitas']!.removeWhere(
            (pf) => id.contains(pf['preferensi_id']),
          );
        }
      default:
        hasil = semua.where((b) => _cocok(r, b)).toList();
        if (r.url.queryParameters['order']?.startsWith('created_at.desc') ??
            false) {
          hasil.sort(
            (a, b) =>
                (b['created_at'] as String).compareTo(a['created_at'] as String),
          );
        }
    }
    if (nama == 'preferensi_pengguna') {
      String namaFasilitas(Object? id) => tabel['fasilitas']!.firstWhere(
        (f) => f['id'] == id,
      )['nama'] as String;
      hasil = [
        for (final b in hasil)
          {
            ...b,
            'preferensi_fasilitas': [
              for (final pf in tabel['preferensi_fasilitas']!)
                if (pf['preferensi_id'] == b['id'])
                  {
                    'fasilitas': {'nama': namaFasilitas(pf['fasilitas_id'])},
                  },
            ],
          },
      ];
    }
    if (nama == 'pengajuan_sewa') {
      hasil = [
        for (final b in hasil)
          {
            ...b,
            'kos': _denganRelasi(
              kos.where((k) => k['id'] == b['kos_id']).firstOrNull,
            ),
          },
      ];
    }
    final tunggal = r.headers['Accept']?.contains('pgrst.object') ?? false;
    if (!tunggal) return _json(hasil);
    return hasil.length == 1
        ? _json(hasil.single)
        : _json({'code': 'PGRST116', 'message': '${hasil.length} rows'}, 406);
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
