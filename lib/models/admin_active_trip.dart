enum TripPunctuality { onTime, delayed }

class AdminActiveTrip {
  final String id;
  final String title;       // "North Secondary AM"
  final String busId;       // "Bus-104"
  final int riders;         // 18
  final int capacity;       // 30
  final TripPunctuality status;

  AdminActiveTrip({
    required this.id,
    required this.title,
    required this.busId,
    required this.riders,
    required this.capacity,
    required this.status,
  });
}
