// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:talas_jarnama/core/theme/app_colors.dart';
// import 'package:talas_jarnama/features/favorites/presentation/pages/empty_favorite_page.dart';
// import 'package:talas_jarnama/features/favorites/presentation/widgets/alert_button.dart';
// import 'package:talas_jarnama/features/favorites/presentation/widgets/build_grid.dart';

// class FavoritePage extends StatelessWidget {
//   const FavoritePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 16),
//             child: TextButton(
//               onPressed: () {
//                 showClearDialog(context);
//               },
//               style: TextButton.styleFrom(
//                 textStyle: const TextStyle(
//                   fontFamily: 'Montserrat',
//                   fontWeight: FontWeight.w600,
//                   fontSize: 16,
//                 ),
//                 foregroundColor: const Color(0xFFFFA500),
//               ),
//               child: const Text("Очистить все"),
//             ),
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         // child: BuildGrid(ads: List.generate(10, (index) => "Ad $index")),
//       ),
//     );
//   }
// }

// void showClearDialog(BuildContext context) {
//   showDialog(
//     context: context,
//     barrierDismissible: true,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

//         title: const Text(
//           'Вы действительно хотите\n  очистить корзину?',
//           textAlign: TextAlign.center,
//         ),
//         titleTextStyle: TextStyle(
//           fontSize: 14,
//           fontWeight: FontWeight.w400,
//           color: Color(0xff1A1A1A),
//         ),
//         actions: [
//           AlertButton(
//             /// ! todo
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => EmptyFavoritePage()),
//               );
//             }, //// !ToDo
//             backColor: AppColors.primary,
//             textColor: Colors.white,
//             title: 'Очистить',
//           ),
//           AlertButton(
//             onTap: () {
//               context.pop();
//             },
//             backColor: Color(0xFFE5E5E5),
//             textColor: Color(0xFF1A1A1A),
//             title: 'Отмена',
//           ),
//         ],
//       );
//     },
//   );
// }
