// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:talas_jarnama/core/theme/app_colors.dart';
// import 'package:talas_jarnama/features/home/presentation/widgets/build_ad_grid.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text(
//           'Талас реклама',

//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,

//         backgroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Image.asset(
//               'assets/icons/notification.png',
//               width: 17,
//               height: 21,
//             ),
//             onPressed: () {
//               context.go('/auth-wrapper');
//             },
//           ),
//         ],
//       ),
//       body: RefreshIndicator(
//         onRefresh: () async {
//           // Жөн гана жүктөө имитациясы
//           await Future.delayed(const Duration(seconds: 1));
//         },
//         color: AppColors.primary,
//         child: Padding(
//           padding: const EdgeInsets.only(top: 16),
//           child: BuildAdGrid(ads: List.generate(10, (index) => "Ad $index")),
//         ),
//       ),
//     );
//   }
// }
