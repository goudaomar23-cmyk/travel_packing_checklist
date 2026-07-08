import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/local_storage.dart';
import '../../data/models/trip_model.dart';
import 'trip_details_view.dart';
import 'add_trip_view.dart';

class TripListView extends StatefulWidget {
  const TripListView({super.key});

  @override
  State<TripListView> createState() => _TripListViewState();
}

class _TripListViewState extends State<TripListView> {
  List<TripModel> _trips = [];

  @override
  void initState() {
    super.initState();
    _loadTrips();
  }

  void _loadTrips() {
    setState(() {
      _trips = PackingLocalStorage.getTrips();
    });
  }

  void _deleteTrip(String id) async {
    await PackingLocalStorage.deleteTrip(id);
    _loadTrips();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 32.0, 24.0, 16.0),
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 28, letterSpacing: -0.5),
                  children: [
                    TextSpan(
                      text: 'My ',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    TextSpan(
                      text: 'Trips',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: ' Planner',
                      style: TextStyle(
                        color: AppColors.accentTeal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: _trips.isEmpty
                  ? Center(
                      child: Text(
                        'No trips planned yet.\nTap + to plan your first journey!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _trips.length,
                      itemBuilder: (context, index) {
                        final trip = _trips[index];
                        final progress = trip.packingProgress;
                        return Dismissible(
                          key: Key(trip.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: AppColors.error,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          onDismissed: (direction) => _deleteTrip(trip.id),
                          child: Card(
                            color: AppColors.secondaryDark,
                            margin: const EdgeInsets.only(bottom: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16),
                              title: Text(
                                trip.title,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(
                                    trip.type,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: progress,
                                      backgroundColor: AppColors.primaryDark,
                                      color: progress == 1.0
                                          ? AppColors.accentGold
                                          : AppColors.accentTeal,
                                      minHeight: 6,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Text(
                                '${(progress * 100).toInt()}%',
                                style: TextStyle(
                                  color: progress == 1.0
                                      ? AppColors.accentGold
                                      : AppColors.textPrimary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        TripDetailsView(trip: trip),
                                  ),
                                );
                                _loadTrips();
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.accentTeal,
        foregroundColor: AppColors.textPrimary,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTripView()),
          );
          if (result == true) _loadTrips();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
