abstract class RadarState {
  final bool isAvailable;
  RadarState({required this.isAvailable});
}

// الحالة الابتدائية: الرادار غير نشط (غير متاح)
class RadarInitial extends RadarState {
  RadarInitial() : super(isAvailable: false);
}

// حالة التحديث عند تغيير وضع الرادار ديناميكياً
class RadarStatusChanged extends RadarState {
  RadarStatusChanged({required super.isAvailable});
}

// عند استقبال طلب جديد
class NewOrderReceivedState extends RadarState {
  final String orderId;
  final String address;
  final String stations;
  final String distance;
  final String duration;
  final String earnings;

  NewOrderReceivedState({
    required super.isAvailable,
    required this.orderId,
    required this.address,
    required this.stations,
    required this.distance,
    required this.duration,
    required this.earnings,
  });
}