// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:talas_jarnama/core/theme/app_colors.dart';
// import 'package:talas_jarnama/core/theme/app_text_styles.dart';
// import 'package:talas_jarnama/features/search/domain/entities/search_entity.dart';

// class SearchItemCard extends StatefulWidget {
//   final SearchItemEntity item;

//   const SearchItemCard({super.key, required this.item});

//   @override
//   State<SearchItemCard> createState() => _SearchItemCardState();
// }

// class _SearchItemCardState extends State<SearchItemCard> {
//   bool isFavorite = false;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Stack(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: AspectRatio(
//                 aspectRatio: 1.0,
//                 child: Image.network(
//                   widget.item.imageUrl,
//                   fit: BoxFit.cover,
//                   loadingBuilder: (context, child, progress) => progress == null
//                       ? child
//                       : const Center(child: CircularProgressIndicator()),
//                   errorBuilder: (_, __, ___) => Container(
//                     color: AppColors.primary,
//                     child: const Icon(Icons.image_not_supported, size: 50),
//                   ),
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 5,
//               left: 5,
//               child: IconButton(
//                 padding: EdgeInsets.zero,
//                 constraints: const BoxConstraints(),
//                 icon: isFavorite
//                     ? const Icon(Icons.favorite, color: AppColors.red, size: 30)
//                     : SvgPicture.asset(
//                         'assets/icons/heartoutline.svg',
//                         width: 30,
//                         height: 30,
//                       ),
//                 onPressed: () {
//                   setState(() {
//                     isFavorite = !isFavorite;
//                   });
//                 },
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 8),

//         Text(
//           widget.item.price,
//           style: AppTextStyles.h1,
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//         ),

//         const SizedBox(height: 6),

//         Text(
//           widget.item.title,
//           style: AppTextStyles.h3,
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//         ),

//         const SizedBox(height: 4),

//         Expanded(
//           flex: 4,
//           child: Text(
//             widget.item.description,
//             style: AppTextStyles.registrationInput,
//             maxLines: 3,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),

//         const SizedBox(height: 8),
//         Row(
//           children: [
//             CircleAvatar(
//               radius: 18,
//               backgroundImage: NetworkImage('https://i.pravatar.cc/150'),
//             ),
//             const SizedBox(width: 20),
//             SvgPicture.asset('assets/icons/call.svg', width: 24, height: 24),
//             const SizedBox(width: 20),
//             SvgPicture.asset(
//               'assets/icons/whatsappgreen.svg',
//               width: 24,
//               height: 24,
//             ),
//             const SizedBox(width: 20),
//             SvgPicture.asset(
//               'assets/icons/telegramblue.svg',
//               width: 24,
//               height: 24,
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//       ],
//     );
//   }
// }
