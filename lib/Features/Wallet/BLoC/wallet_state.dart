class WalletState {
  final double balance;
  final double weeklyTotal;
  final List<double> weeklyData;
  final List<Map<String, dynamic>> transactions;
  final List<Map<String, dynamic>> trips;

  WalletState({
    this.balance = 47300,
    this.weeklyTotal = 73100,
    this.weeklyData = const [40, 60, 35, 70, 50, 95, 25],
    this.transactions = const [
      {"title": "أرباح طلب", "amount": 2800, "id": "ORD-7841"},
      {"title": "سحب رصيد", "amount": -20000, "id": ""},
    ],
    this.trips = const [
      {"name": "سارة العبيدي", "amount": 2800, "id": "ORD-7841", "duration": "28 دقيقة"},
    ],
  });
}