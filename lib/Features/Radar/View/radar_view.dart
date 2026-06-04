import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../Core/Colors/app_colors.dart';

import '../../../Core/Radius/AppRadius.dart';
import '../../Order/BLoC/order_bloc.dart';
import '../../Order/View/order_view.dart';
import '../BLoC/radar_bloc.dart';
import '../BLoC/radar_event.dart';
import '../BLoC/radar_state.dart';

class RadarView extends StatefulWidget {
  const RadarView({super.key});

  @override
  State<RadarView> createState() => _RadarViewState();
}

class _RadarViewState extends State<RadarView> with SingleTickerProviderStateMixin {
  final colors = AppColors();
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RadarBloc(),
      child: BlocListener<RadarBloc, RadarState>(
        // 🛠️ الاستماع للحالة برمجياً: عند صدور حالة طلب جديد من البلوك، يتم إظهار البطاقة فوراً
        listener: (context, state) {
          if (state is NewOrderReceivedState) {
            _showNewOrderBottomSheet(context, state);
          }
        },
        child: BlocBuilder<RadarBloc, RadarState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: colors.scaffoldBackground,
              body: Padding(
                padding: const EdgeInsets.all(AppSizes.paddingMd),
                child: Column(
                  children: [
                    const SizedBox(height: 8),

                    // --- هيدر الترحيب العلوي والإشعارات ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: colors.primaryGreen,
                                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                              ),
                              child: const Center(
                                child: Text("م", style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("مرحباً،", style: TextStyle(color: colors.textSecondary, fontSize: 13, fontFamily: 'Cairo')),
                                Text("محمد علي كلاي", style: TextStyle(color: colors.textMain, fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                              ],
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.cardBackground,
                            shape: BoxShape.circle,
                            border: Border.all(color: colors.cardBorder),
                          ),
                          child: Icon(Icons.notifications_none_rounded, color: colors.primaryGreen, size: 24),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // --- كروت الإحصائيات (أرباح اليوم / رحلات اليوم) ---
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(AppSizes.paddingMd),
                            decoration: BoxDecoration(
                              color: colors.cardBackground,
                              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                              border: Border.all(color: colors.cardBorder),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("أرباح اليوم", style: TextStyle(color: colors.textSecondary, fontSize: 13, fontFamily: 'Cairo')),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  textDirection: TextDirection.rtl,
                                  children: [
                                    Text("12,300 ", style: TextStyle(color: colors.primaryGreen, fontSize: 20, fontWeight: FontWeight.bold)),
                                    Text("د.ع", style: TextStyle(color: colors.primaryGreen, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(AppSizes.paddingMd),
                            decoration: BoxDecoration(
                              color: colors.cardBackground,
                              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                              border: Border.all(color: colors.cardBorder),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("رحلات اليوم", style: TextStyle(color: colors.textSecondary, fontSize: 13, fontFamily: 'Cairo')),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  textDirection: TextDirection.rtl,
                                  children: [
                                    Text("4 ", style: TextStyle(color: colors.primaryGreen, fontSize: 20, fontWeight: FontWeight.bold)),
                                    Text("رحلة", style: TextStyle(color: colors.primaryGreen, fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    // --- مساحة الرادار المركزية الكبرى ---
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: colors.cardBackground.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: colors.cardBorder),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // ويدجيت تاغ المنطقة العلوي الثابت داخل الرادار
                            Positioned(
                              top: 20,
                              right: 20,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0D1527),
                                  borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text("منطقة الكرادة", style: TextStyle(color: colors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: Colors.blue,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // أنميشن الهالات النبضية الدائرية (يتحرك فقط عندما يكون الرادار متاحاً)
                            if (state.isAvailable)
                              ...List.generate(3, (index) {
                                return AnimatedBuilder(
                                  animation: _pulseController,
                                  builder: (context, child) {
                                    double progress = (_pulseController.value + (index / 3)) % 1.0;
                                    return Container(
                                      width: 100 + (progress * 220),
                                      height: 100 + (progress * 220),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: colors.primaryGreen.withOpacity(0.15 * (1 - progress)),
                                        border: Border.all(
                                          color: colors.primaryGreen.withOpacity(0.3 * (1 - progress)),
                                          width: 1.5,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }),

                            // الدائرة المركزية الثابتة للرادار وبداخلها حرف الكابتن
                            Container(
                              width: 84,
                              height: 84,
                              decoration: BoxDecoration(
                                color: const Color(0xFF090D14),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: state.isAvailable ? colors.primaryGreen : colors.textMuted,
                                  width: 2,
                                ),
                                boxShadow: state.isAvailable ? [
                                  BoxShadow(
                                    color: colors.primaryGreen.withOpacity(0.3),
                                    blurRadius: 20,
                                    spreadRadius: 2,
                                  )
                                ] : [],
                              ),
                              child: Center(
                                child: Container(
                                  width: 68,
                                  height: 68,
                                  decoration: BoxDecoration(
                                    color: state.isAvailable ? colors.primaryGreen : colors.textMuted.withOpacity(0.3),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      "م",
                                      style: TextStyle(
                                        color: state.isAvailable ? Colors.black : colors.textSecondary,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // النص التوضيحي السفلي للرادار
                            Positioned(
                              bottom: 32,
                              child: Text(
                                state.isAvailable ? "الرادار نشط.. بانتظار الطلبات" : "فعّل الرادار لاستقبال الطلبات",
                                style: TextStyle(
                                  color: state.isAvailable ? colors.textMain : colors.textSecondary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // --- زر تفعيل وتعطيل الرادار السفلي الطويل ---
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: state.isAvailable ? colors.primaryGreen : Colors.transparent,
                          side: BorderSide(color: state.isAvailable ? Colors.transparent : colors.textMuted, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () {
                          context.read<RadarBloc>().add(ToggleRadarStatusEvent());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: state.isAvailable ? Colors.black : colors.textSecondary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              state.isAvailable ? "متاح للعمل" : "غير متاح",
                              style: TextStyle(
                                color: state.isAvailable ? Colors.black : colors.textMain,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // 🛠️ دالة بناء الـ Bottom Sheet الداكن لاستعراض تفاصيل الطلب الجديد المستلم من الـ BLoC ديناميكياً
  void _showNewOrderBottomSheet(BuildContext context, NewOrderReceivedState orderState) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF111827),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.textMuted.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      orderState.orderId,
                      style: TextStyle(color: colors.textMain, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF064E3B),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "طلب جديد",
                        style: TextStyle(color: Color(0xFF34D399), fontSize: 12, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildOrderInfoRow(Icons.location_on_rounded, "العنوان", orderState.address, Colors.redAccent),
                const SizedBox(height: 16),
                _buildOrderInfoRow(Icons.storefront_rounded, "المحطات", orderState.stations, Colors.purpleAccent),
                const SizedBox(height: 16),
                _buildOrderInfoRow(Icons.navigation_rounded, "المسافة", orderState.distance, Colors.orangeAccent),
                const SizedBox(height: 16),
                _buildOrderInfoRow(Icons.access_time_filled_rounded, "الوقت المتوقع", orderState.duration, Colors.white),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF07271F),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colors.primaryGreen.withOpacity(0.2)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.monetization_on_rounded, color: colors.primaryGreen, size: 36),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("أرباحك من هذا الطلب", style: TextStyle(color: colors.textSecondary, fontSize: 13, fontFamily: 'Cairo')),
                          const SizedBox(height: 4),
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Text("${orderState.earnings} ", style: TextStyle(color: colors.primaryGreen, fontSize: 24, fontWeight: FontWeight.bold)),
                              Text("د.ع", style: TextStyle(color: colors.primaryGreen, fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1F2937),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () => Navigator.pop(context),
                          child: Text("رفض", style: TextStyle(color: colors.textSecondary, fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colors.primaryGreen,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BlocProvider(
                                  create: (context) => OrderBloc(),
                                  child: OrderView(orderId: orderState.orderId),
                                ),
                              ),
                            );
                          },
                          child: const Text("قبول الطلب", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderInfoRow(IconData icon, String title, String value, Color iconColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 12),
        Text("$title :", style: TextStyle(color: colors.textSecondary, fontSize: 14, fontFamily: 'Cairo')),
        const Spacer(),
        Text(value, style: TextStyle(color: colors.textMain, fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
      ],
    );
  }
}