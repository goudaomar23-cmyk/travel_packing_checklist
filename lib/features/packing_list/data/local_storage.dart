import 'package:hive_flutter/hive_flutter.dart';
import 'package:travel_packing_checklist/features/packing_list/data/models/trip_model.dart'
    show TripModel;

class PackingLocalStorage {
  static const String _boxName = 'travel_trips_box';
  static final Box _box = Hive.box(_boxName);

  static Future<void> init() async {
    await Hive.openBox(_boxName);
  }

  static Future<void> saveTrip(TripModel trip) async {
    await _box.put(trip.id, trip.toMap());
  }

  static List<TripModel> getTrips() {
    final List<TripModel> trips = [];
    for (var key in _box.keys) {
      final map = _box.get(key);
      if (map != null) {
        trips.add(TripModel.fromMap(Map<String, dynamic>.from(map)));
      }
    }
    trips.sort((a, b) => b.date.compareTo(a.date));
    return trips;
  }

  static Future<void> deleteTrip(String id) async {
    await _box.delete(id);
  }
}
