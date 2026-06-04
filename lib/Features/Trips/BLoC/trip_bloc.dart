import 'package:flutter_bloc/flutter_bloc.dart';
import 'trip_event.dart';
import 'trip_state.dart';

class TripBloc extends Bloc<TripEvent, TripState> {
  TripBloc() : super(TripLoadedState(
    totalEarnings: 15200,
    todayTrips: [
      {"name": "سارة العبيدي", "id": "ORD-7841", "amount": 2800, "rating": 5, "duration": "28 دقيقة", "stops": 2, "location": "الكرادة"},
      {"name": "محمد الجبوري", "id": "ORD-7839", "amount": 3500, "rating": 5, "duration": "34 دقيقة", "stops": 3, "location": "زيونة"},
    ],
    yesterdayTrips: [
      {"name": "فاطمة الربيعي", "id": "ORD-7835", "amount": 2200, "rating": 4, "duration": "22 دقيقة", "stops": 2, "location": "الكرادة"},
      {"name": "أحمد الكريمي", "id": "ORD-7830", "amount": 4100, "rating": 5, "duration": "41 دقيقة", "stops": 3, "location": "المنصور"},
    ],
    olderTrips: [
      {"name": "خالد الدوري", "id": "ORD-7825", "amount": 2600, "rating": 5, "duration": "26 دقيقة", "stops": 2, "location": "الجادرية"},
    ],
  )) {
    on<FetchTripHistoryEvent>((event, emit) {
      // هنا يمكنك إضافة منطق استدعاء الـ API لاحقاً
    });
  }
}