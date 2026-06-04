import 'package:flutter_bloc/flutter_bloc.dart';

import 'account_state.dart';

class AccountBloc extends Bloc<dynamic, AccountState> {
  AccountBloc() : super(AccountState());
}