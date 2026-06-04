import 'package:flutter_bloc/flutter_bloc.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial([
    {"name": "أرز بسمتي 5 كجم", "isCollected": false},
    {"name": "زيت دوار الشمس 1.5 لتر", "isCollected": false},
  ])) {

    on<ToggleProductEvent>((event, emit) {
      final updatedProducts = List<Map<String, dynamic>>.from(state.products);
      updatedProducts[event.index]['isCollected'] = !updatedProducts[event.index]['isCollected'];

      emit(OrderUpdatedState(products: updatedProducts, currentStage: state.currentStage));
    });

    on<ChangeOrderStageEvent>((event, emit) {
      emit(OrderUpdatedState(products: state.products, currentStage: event.newStage));
    });
  }
}