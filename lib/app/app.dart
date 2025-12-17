import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/favorites/pages/favorites_page.dart';

/*import 'package:talas_jarnama/routes/go_router.dart';

 class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: goRouter,

      theme: ThemeData(),
    );
  }
}
 */
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const FavoritesPage(),
      theme: ThemeData(primarySwatch: Colors.amber),
    );
  }
}
