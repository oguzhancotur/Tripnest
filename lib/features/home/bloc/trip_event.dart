import 'package:flutter/material.dart';

abstract class TripEvent {}

class LoadTrips extends TripEvent {
  final String? country;
  final String? region;
  final String? category;
  final DateTimeRange? dateRange;
  final String? searchQuery;

  LoadTrips({
    this.country,
    this.region,
    this.category,
    this.dateRange,
    this.searchQuery,
  });
}

class ToggleFavorite extends TripEvent {
  final String tripId;
  ToggleFavorite(this.tripId);
}

class ToggleViewType extends TripEvent {}

class ApplyFilter extends TripEvent {
  final String? country;
  final String? region;
  final String? category;
  final DateTimeRange? dateRange;

  ApplyFilter({this.country, this.region, this.category, this.dateRange});
}
