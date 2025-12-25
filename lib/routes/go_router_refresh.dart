import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoRouterRefreshBloc<T> extends ChangeNotifier {
  GoRouterRefreshBloc(this.cubit) {
    _subscription = cubit.stream.listen((_) => notifyListeners());
  }

  final Cubit<T> cubit;
  late final StreamSubscription _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
