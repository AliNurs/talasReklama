import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

Widget buildImage(String? url) {
  if (url == null || url.isEmpty) {
    return Image.asset('assets/images/faq.jpg', fit: BoxFit.cover);
  }

  return CachedNetworkImage(
    imageUrl: url,
    fit: BoxFit.cover,
    placeholder: (_, __) => const Center(child: CircularProgressIndicator()),
    errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported),
  );
}
