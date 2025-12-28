// import 'package:flutter/material.dart';

// abstract class BaseScope extends InheritedWidget {
//   const BaseScope({required super.child});

//   static T of<T extends BaseScope>(BuildContext context) {
//     final scope = context.dependOnInheritedWidgetOfExactType<T>();
//     assert(scope != null);
//     return scope!;
//   }
// }

import 'package:flutter/widgets.dart';

abstract class BaseScope extends InheritedWidget {
  const BaseScope({super.key, required super.child});

  static T of<T extends BaseScope>(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<T>();
    assert(scope != null, 'No $T found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(covariant BaseScope oldWidget) => false;
}
