import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme.dart';
import 'chat_button.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.nama, required this.onChat});

  final String nama;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) {
    final s = uiScale(context);
    TextStyle judul(double ukuran, double tinggi) => TextStyle(
      color: Colors.white,
      fontSize: ukuran * s,
      fontWeight: FontWeight.w700,
      height: tinggi,
    );
    return Padding(
      padding: EdgeInsets.only(left: 36 * s, right: 30 * s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            'assets/icons/kos/logo_small.svg',
            width: 41.4 * s,
            height: 43 * s,
          ),
          SizedBox(height: 15 * s),
          Row(
            children: [
              Expanded(child: Text('HELLO,', style: judul(56.5, 1.13))),
              ChatButton(onPressed: onChat),
            ],
          ),
          Text(
            '$nama !',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: judul(43.9, 1.3),
          ),
        ],
      ),
    );
  }
}
