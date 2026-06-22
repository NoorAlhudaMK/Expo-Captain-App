import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../Core/Colors/app_colors.dart';
import '../../../Core/Radius/AppRadius.dart';
import '../BLoC/wallet_bloc.dart';
import '../BLoC/wallet_state.dart';

class WalletView extends StatelessWidget {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      body: SafeArea(
        child: BlocBuilder<WalletBloc, WalletState>(
          builder: (context, state) {
            return ListView(
              padding: const EdgeInsets.all(AppSizes.paddingMd),
              children: [
                const Text(
                  "محفظتي",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                const SizedBox(height: 16),
                _buildBalanceCard(context, colors, state),
                const SizedBox(height: 20),
                _buildWeeklyChart(colors, state),
                const SizedBox(height: 20),
                _buildTopStatsRow(colors),
                const SizedBox(height: 20),







                _buildTransactionList(colors, state),
              ],
            );
          },
        ),
      ),
    );
  }

  // بطاقة الرصيد الأساسية
  Widget _buildBalanceCard(
    BuildContext context,
    AppColors colors,
    WalletState state,
  ) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: colors.cardBackground,
      borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      border: Border.all(color: colors.cardBorder),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.account_balance_wallet, color: colors.primary),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: colors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "الرصيد المتاح",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          "${state.balance.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} د.ع",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                ),
                onPressed: () => _showTransferModal(context, colors, state),
                child: const Text(
                  "طلب تحويل",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: colors.textSecondary),
                ),
                onPressed: () {},
                child: Text(
                  "تاريخ السحوبات",
                  style: TextStyle(color: colors.textSecondary),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );

  void _showTransferModal(BuildContext context, AppColors colors, WalletState state) {
    String selectedMethod = "حساب بنكي";

    showModalBottomSheet(
      context: context,
      backgroundColor: colors.cardBackground,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (_) {
        final height = MediaQuery.of(context).size.height * 0.75;
        return SizedBox(
          height: height,
          child: StatefulBuilder(
          builder: (context, setModalState) => Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(child: Text("طلب تحويل الأرباح", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Cairo'))),
                const SizedBox(height: 10),
                Center(child: Text("الرصيد المتاح: 47,300 د.ع", style: TextStyle(color: colors.textSecondary, fontFamily: 'Cairo'))),
                const SizedBox(height: 20),

                const Text("المبلغ المراد تحويله (د.ع)", style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
                const SizedBox(height: 8),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "أدخل المبلغ",
                    hintStyle: TextStyle(color: Colors.white24),
                    filled: true,
                    fillColor: colors.scaffoldBackground,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 15),
                // أزرار المبالغ السريعة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildAmountButton("30,000 د.ع"),
                    _buildAmountButton("20,000 د.ع"),
                    _buildAmountButton("10,000 د.ع"),
                  ],
                ),
                const SizedBox(height: 20),
                // ---------------------------

                _buildPaymentMethod(colors, "حساب بنكي", Icons.account_balance, selectedMethod, (val) => setModalState(() => selectedMethod = val!)),
                _buildPaymentMethod(colors, "FassCash", Icons.flash_on, selectedMethod, (val) => setModalState(() => selectedMethod = val!)),
                _buildPaymentMethod(colors, "Qi Card", Icons.credit_card, selectedMethod, (val) => setModalState(() => selectedMethod = val!)),

                const SizedBox(height: 20),
                Row(children: [
                  Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text("إلغاء", style: TextStyle(fontFamily: 'Cairo')))),
                  const SizedBox(width: 10),
                  Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: colors.primary), onPressed: (){}, child: const Text("تأكيد التحويل", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontFamily: 'Cairo')))),
                ]),
              ],
            ),
          ),
                ),
        );
      },
    );
  }

  Widget _buildAmountButton(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors().cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontFamily: 'Cairo')),
    );
  }

  Widget _buildPaymentMethod(AppColors colors, String title, IconData icon, String selectedMethod, Function(String?) onChanged) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
        color: colors.secondaryBtnBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selectedMethod == title ? colors.primary : Colors.transparent)
    ),
    child: ListTile(
      leading: Icon(icon, color: colors.primary),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: Radio<String>(
        value: title,
        groupValue: selectedMethod,
        activeColor: colors.primary,
        onChanged: onChanged,
      ),
      onTap: () => onChanged(title),
    ),
  );

  Widget _buildWeeklyChart(AppColors colors, WalletState state) => Container(
    height: 220,
    padding: const EdgeInsets.all(AppSizes.paddingMd),
    decoration: BoxDecoration(
      color: colors.cardBackground,
      borderRadius: BorderRadius.circular(AppSizes.radiusLg),
    ),
    child: BarChart(
      BarChartData(
        barGroups: List.generate(
          7,
          (i) => BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: state.weeklyData[i],
                color: i == 5 ? Colors.blue : colors.primary,
                width: 20,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, m) => Text(
                ['سبت', 'جمعة', 'خميس', 'أربعاء', 'ثلاثاء', 'إثنين', 'أحد'][v
                    .toInt()],
                style: const TextStyle(color: Colors.white24, fontSize: 10),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildTopStatsRow(AppColors colors) => Row(
    children: [
      _buildStatBox("98%", "إتمام", Icons.emoji_events, Colors.orange),
      const SizedBox(width: 8),
      _buildStatBox("4.9", "التقييم", Icons.star, Colors.amber),
      const SizedBox(width: 8),
      _buildStatBox("94%", "القبول", Icons.flash_on, colors.primary),
    ],
  );

  Widget _buildStatBox(String v, String l, IconData i, Color c) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors().cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Column(
        children: [
          Icon(i, color: c),
          Text(
            v,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            l,
            style: TextStyle(color: AppColors().textSecondary, fontSize: 10),
          ),
        ],
      ),
    ),
  );

  Widget _buildTransactionList(AppColors colors, WalletState state) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("سجل العمليات", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
            Text("${state.transactions.length} عملية", style: TextStyle(color: colors.textSecondary, fontFamily: 'Cairo')),
          ],
        ),
      ),
      const SizedBox(height: 10),
      ...state.transactions.map((tx) => _buildTransactionItem(colors, tx)),
    ],
  );

  Widget _buildTransactionItem(AppColors colors, Map<String, dynamic> tx) {
    bool isPositive = tx['amount'] > 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: colors.cardBackground, borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: colors.secondaryBtnBg, shape: BoxShape.circle),
            child: Icon(tx['type'] == 'withdraw' ? Icons.arrow_upward : Icons.arrow_downward,
                color: isPositive ? colors.primary : Colors.red),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tx['title'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
            Text("${tx['id']}  •  ${tx['time']}", style: TextStyle(color: colors.textSecondary, fontSize: 12)),
          ]),
          const Spacer(),
          Text("${isPositive ? '+' : ''}${tx['amount']} د.ع",
              style: TextStyle(color: isPositive ? colors.primary : Colors.red, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}