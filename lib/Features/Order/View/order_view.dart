import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../MainPage/BLoC/home_bloc.dart';
import '../../MainPage/BLoC/home_event.dart';
import '../../MainPage/View/main_home_page.dart';
import '../../../Core/Colors/app_colors.dart';
import '../BLoC/order_bloc.dart';
import '../BLoC/order_event.dart';
import '../BLoC/order_state.dart';

class OrderView extends StatelessWidget {
  final String orderId;
  final colors = AppColors();

  OrderView({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrderBloc, OrderState>(
      listener: (context, state) {
        if (state.currentStage == "delivered") {
          context.read<HomeBloc>().add(ChangeTabEvent(0));

          // 2. الانتقال لصفحة الـ MainHomePage
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => MainHomePage()),
            (route) => false,
          );
        }
      },
      child: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          bool allCollected = state.products.isNotEmpty &&
              state.products.every((p) => p['isCollected'] == true);

          return Directionality(
            textDirection: TextDirection.rtl,
            child: SafeArea(
              child: Scaffold(
                backgroundColor: colors.scaffoldBackground,
                appBar: _buildAppBar(),
                body: Column(
                  children: [
                    _buildProgressHeader(state),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          _buildClientCard(),
                          // يظهر العنوان فقط إذا تجاوزنا مرحلة الجمع
                          if (state.currentStage != "collecting") _buildDeliveryAddress(),
                          const SizedBox(height: 16),
                          _buildStationItem(context, state, "بقالة الأمل", "شارع فلسطين", 0, true),
                          const SizedBox(height: 12),
                          _buildStationItem(context, state, "مزرعة الطازج", "سوق الشورجة", 1, false),
                          const SizedBox(height: 12),
                          _buildStationItem(context, state, "ملحمة الأصيل", "شارع الكفاح", 2, false),
                        ],
                      ),
                    ),
                    _buildBottomButton(context, state, allCollected),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  AppBar _buildAppBar() => AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    title: Text(orderId, style: const TextStyle(color: Colors.white, fontFamily: 'Cairo')),
    automaticallyImplyLeading: false,
  );

  Widget _buildProgressHeader(OrderState state) {
    bool isShipping = state.currentStage == "shipping";
    bool isAtCustomer = state.currentStage == "at_customer";
    bool isDelivered = state.currentStage == "delivered";

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStep("جاري الجمع", Icons.shopping_cart, true),
              _buildStep("في الطريق", Icons.directions_car, isShipping || isAtCustomer || isDelivered),
              _buildStep("تم التسليم", Icons.check_box, isDelivered),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: isDelivered ? 1.0 : (isAtCustomer ? 0.75 : (isShipping ? 0.5 : 0.25)),
            backgroundColor: Colors.white10,
            valueColor: AlwaysStoppedAnimation(colors.primaryGreen),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context, OrderState state, bool allCollected) {
    String text;
    VoidCallback? onPressed;

    switch (state.currentStage) {
      case "collecting":
        text = "توصيل الطلب";
        onPressed = allCollected ? () => context.read<OrderBloc>().add(ChangeOrderStageEvent(newStage: "shipping")) : null;
        break;
      case "shipping":
        text = "تم الوصول إلى الزبون";
        onPressed = () => context.read<OrderBloc>().add(ChangeOrderStageEvent(newStage: "at_customer"));
        break;
      case "at_customer":
        text = "تم التسليم";
        onPressed = () => context.read<OrderBloc>().add(ChangeOrderStageEvent(newStage: "delivered"));
        break;
      default:
        return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: onPressed != null ? colors.primaryGreen : Colors.grey),
          onPressed: onPressed,
          child: Text(text, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildStationItem(BuildContext context, OrderState state, String title, String sub, int index, bool isExpanded) {
    return Container(
      decoration: BoxDecoration(color: colors.cardBackground, borderRadius: BorderRadius.circular(16)),
      child: ExpansionTile(
        initiallyExpanded: isExpanded,
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: Text(sub, style: TextStyle(color: colors.textSecondary)),
        leading: const Icon(Icons.storefront, color: Colors.green),
        children: state.products.map((product) => ListTile(
          leading: Checkbox(
            value: product['isCollected'],
            // لا يمكن تعديل المنتجات إلا في مرحلة الجمع
            onChanged: state.currentStage == "collecting"
                ? (val) => context.read<OrderBloc>().add(ToggleProductEvent(index: state.products.indexOf(product)))
                : null,
          ),
          title: Text(product['name'], style: const TextStyle(color: Colors.white)),
        )).toList(),
      ),
    );
  }

  Widget _buildDeliveryAddress() => Container(
    margin: const EdgeInsets.symmetric(vertical: 10),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
    child: const Text("العنوان: شارع 14 رمضان، منزل رقم 22", style: TextStyle(color: Colors.white)),
  );

  Widget _buildClientCard() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: colors.cardBackground, borderRadius: BorderRadius.circular(12)),
    child: Row(
      children: [
        const Text("العميل: أحمد الكريمي", style: TextStyle(color: Colors.white)),
        const Spacer(),
        const Icon(Icons.phone, color: Colors.blue),
      ],
    ),
  );

  Widget _buildStep(String label, IconData icon, bool active) => Column(
    children: [
      Icon(icon, color: active ? Colors.green : Colors.grey),
      Text(label, style: TextStyle(color: active ? Colors.green : Colors.grey)),
    ],
  );
}