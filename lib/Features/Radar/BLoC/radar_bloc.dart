import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'radar_event.dart';
import 'radar_state.dart';

class RadarBloc extends Bloc<RadarEvent, RadarState> {
  Timer? _orderTimer;

  RadarBloc() : super(RadarInitial()) {

    on<ToggleRadarStatusEvent>((event, emit) {
      final newStatus = !state.isAvailable;
      emit(RadarStatusChanged(isAvailable: newStatus));

      // إذا أصبح الكابتن متاحاً للعمل، نبدأ مؤقت الـ 5 ثوانٍ للطلب الجديد
      if (newStatus) {
        _orderTimer?.cancel();
        _orderTimer = Timer(const Duration(seconds: 5), () {
          add(TriggerIncomingOrderEvent());
        });
      } else {
        _orderTimer?.cancel();
      }
    });

    // 🟢 معالجة حدث وصول الطلب وبث بياناته للواجهة
    on<TriggerIncomingOrderEvent>((event, emit) {
      if (state.isAvailable) {
        emit(NewOrderReceivedState(
          isAvailable: true,
          orderId: "ORD-7842",
          address: "حي الكرادة، شارع أبو نواس، بناية رقم 14",
          stations: "3 محلات",
          distance: "2.4 كم",
          duration: "22 دقيقة",
          earnings: "3,200",
        ));
      }
    });
  }

  @override
  Future<void> close() {
    _orderTimer?.cancel();
    return super.close();
  }
}