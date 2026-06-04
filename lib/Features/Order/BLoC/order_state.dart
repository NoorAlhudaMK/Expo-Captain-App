abstract class OrderState {
  final List<Map<String, dynamic>> products;
  final String currentStage; // إضافة المرحلة الحالية: "collecting", "shipping", "delivered"

  OrderState({required this.products, required this.currentStage});
}

class OrderInitial extends OrderState {
  OrderInitial(List<Map<String, dynamic>> initialProducts)
      : super(products: initialProducts, currentStage: "collecting");
}

class OrderUpdatedState extends OrderState {
  OrderUpdatedState({required super.products, required super.currentStage});
}