import 'package:tripnest/features/home/models/trip_model.dart';

abstract class TripState {}

class TripInitial extends TripState {}

class TripLoading extends TripState {}

class TripLoaded extends TripState {
  final List<Trip> trips;
  final bool isGridView;

  TripLoaded(this.trips, {this.isGridView = true});
}

class TripError extends TripState {
  final String message;
  TripError(this.message);
}
