import 'package:flutter/foundation.dart';
import 'package:task_manager/features/auth/presentation/bloc/auth_bloc.dart';

class AuthRefresh extends ChangeNotifier {
  AuthRefresh(this._bloc) {
    _bloc.stream.listen((_) => notifyListeners());
  }

  final AuthBloc _bloc;
}
