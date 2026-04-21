class Waypoint {
  final int id;
  final String type;
  final double latitude;
  final double longitude;

  Waypoint({
    required this.id,
    required this.type,
    required this.latitude,
    required this.longitude,
  });

  factory Waypoint.fromJson(Map<String, dynamic> json) {
    return Waypoint(
      id: json['id'],
      type: json['type'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
