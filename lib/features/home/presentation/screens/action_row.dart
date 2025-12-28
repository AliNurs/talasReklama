import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../domain/entities/ad_entity.dart';
import '../../utils/launchers.dart';

class AdActionsRow extends StatelessWidget {
  final AdEntity ad;
  const AdActionsRow({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Bounceable(
          onTap: () {
            // TODO: профиль автора / страница автора
          },
          child: CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage(
              ad.images.isNotEmpty
                  ? ad.images.first
                  : "https://upload.wikimedia.org/wikipedia/commons/thumb/d/d9/Convex_lens_%28magnifying_glass%29_and_upside-down_image.jpg/500px-Convex_lens_%28magnifying_glass%29_and_upside-down_image.jpg", // : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQvvCQVac9Uyve1D3PAdnSNMhZHb6wY0LYmw&s',
              // : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQvvCQVac9Uyve1D3PAdnSNMhZHb6wY0LYmw&s',
            ),
            // backgroundImage: NetworkImage(ad.authorAvatarUrl),
          ),
        ),
        const Spacer(),

        IconButton(
          visualDensity: VisualDensity.compact,
          onPressed: () => AppLauncher.phone('+996505111577'),
          // onPressed: () => AppLauncher.phone(ad.phone),
          icon: SvgPicture.asset('assets/icons/call.svg', width: 22),
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          onPressed: () => AppLauncher.whatsapp("+996505111577"),
          icon: SvgPicture.asset(
            color: Colors.green,
            'assets/icons/whatsapp.svg',
            width: 22,
          ),
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          onPressed: () => AppLauncher.telegram('@sattarzhanov_pm'),
          icon: SvgPicture.asset(
            color: Colors.blue,
            'assets/icons/telegram.svg',
            width: 22,
          ),
        ),
      ],
    );
  }
}
