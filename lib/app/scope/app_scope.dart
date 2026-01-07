import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

import '../../core/constants/network/dio_client.dart';
import 'base_scope.dart';

class AppScope extends BaseScope {
  final Dio dio;

  AppScope._internal({required super.child, required this.dio});

  factory AppScope({required Widget child}) {
    final dio = DioClient.create();

    return AppScope._internal(dio: dio, child: child);
  }

  static AppScope of(BuildContext context) => BaseScope.of<AppScope>(context);
}

// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';

// import '../network/dio_client.dart';

// class AppScope extends InheritedWidget {
//   final Dio dio;

//   const AppScope._internal({required super.child, required this.dio});

//   factory AppScope({required Widget child}) {
//     final dio = DioClient.create();

//     return AppScope._internal(dio: dio, child: child);
//   }

//   static AppScope of(BuildContext context) {
//     final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
//     assert(scope != null, 'No AppScope found in context');
//     return scope!;
//   }

//   @override
//   bool updateShouldNotify(AppScope oldWidget) => dio != oldWidget.dio;
// }
