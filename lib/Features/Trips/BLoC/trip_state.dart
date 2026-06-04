abstract class TripState {
  final List<Map<String, dynamic>> todayTrips;
  final List<Map<String, dynamic>> yesterdayTrips;
  final List<Map<String, dynamic>> olderTrips;
  final double totalEarnings;

  TripState({
    required this.todayTrips,
    required this.yesterdayTrips,
    required this.olderTrips,
    required this.totalEarnings,
  });
}

class TripLoadedState extends TripState {
  TripLoadedState({
    required super.todayTrips,
    required super.yesterdayTrips,
    required super.olderTrips,
    required super.totalEarnings,
  });
}