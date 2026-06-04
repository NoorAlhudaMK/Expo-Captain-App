import 'package:flutter_bloc/flutter_bloc.dart';

import 'wallet_event.dart';
import 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  WalletBloc() : super(WalletState()) {
    on<FetchWalletData>((event, emit) => emit(WalletState()));
  }
}