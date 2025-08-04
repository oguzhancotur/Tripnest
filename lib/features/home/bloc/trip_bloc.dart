import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tripnest/features/home/bloc/trip_event.dart';
import 'package:tripnest/features/home/models/trip_model.dart';
import 'package:tripnest/features/home/repository/trip_repository.dart';
import 'trip_state.dart';

class TripBloc extends Bloc<TripEvent, TripState> {
  final TripRepository repository;
  bool isGrid = true;
  List<Trip> _allTrips = []; // Tüm seyahatleri tutmak için yeni liste

  List<Trip> get allTrips => _allTrips;

  TripBloc({required this.repository}) : super(TripInitial()) {
    on<LoadTrips>(_onLoadTrips);
    on<ToggleFavorite>(_onToggleFavorite);
    on<ToggleViewType>(_onToggleViewType);
    on<ApplyFilter>(_onApplyFilter);
  }

  Future<void> _onLoadTrips(LoadTrips event, Emitter<TripState> emit) async {
    emit(TripLoading());
    try {
      _allTrips = await repository.fetchTrips();
      final favoriteTripIds = await repository.getFavoriteTripIds();

      // Favori durumlarını güncelle
      _allTrips = _allTrips.map((trip) {
        return trip.copyWith(isFavorite: favoriteTripIds.contains(trip.id));
      }).toList();

      // Yükleme sırasında filtreleri uygula
      List<Trip> filteredTrips = List.from(_allTrips);
      if (event.country != null && event.country!.isNotEmpty) {
        filteredTrips = filteredTrips
            .where((trip) =>
                trip.country.toLowerCase() == event.country!.toLowerCase())
            .toList();
      }
      if (event.region != null && event.region!.isNotEmpty) {
        filteredTrips = filteredTrips
            .where((trip) =>
                trip.region.toLowerCase() == event.region!.toLowerCase())
            .toList();
      }
      if (event.category != null && event.category!.isNotEmpty) {
        filteredTrips = filteredTrips
            .where((trip) =>
                trip.category.toLowerCase() == event.category!.toLowerCase())
            .toList();
      }
      if (event.dateRange != null) {
        filteredTrips = filteredTrips.where((trip) {
          final tripStart = DateTime.parse(trip.startDate);
          final tripEnd = DateTime.parse(trip.endDate);
          return tripEnd.isAfter(event.dateRange!.start) &&
              tripStart.isBefore(event.dateRange!.end);
        }).toList();
      }

      if (event.searchQuery != null && event.searchQuery!.isNotEmpty) {
        filteredTrips = filteredTrips
            .where((trip) =>
                trip.title.toLowerCase().contains(event.searchQuery!.toLowerCase()))
            .toList();
      }

      emit(TripLoaded(filteredTrips, isGridView: isGrid));
    } catch (e) {
      emit(TripError('Veriler yüklenemedi: $e'));
    }
  }

  Future<void> _onToggleFavorite(ToggleFavorite event, Emitter<TripState> emit) async {
    final index = _allTrips.indexWhere((t) => t.id == event.tripId);
    if (index != -1) {
      final currentTrip = _allTrips[index];
      final newFavoriteStatus = !currentTrip.isFavorite;

      // UI'ı hemen güncelle (optimistik güncelleme)
      _allTrips[index] = currentTrip.copyWith(isFavorite: newFavoriteStatus);
      emit(TripLoaded(List.from(_allTrips), isGridView: isGrid));

      try {
        // Firestore'da favori durumunu güncelle
        await repository.toggleFavoriteStatus(event.tripId, newFavoriteStatus);
      } catch (e) {
        // Hata durumunda UI'ı geri al
        _allTrips[index] = currentTrip.copyWith(isFavorite: !newFavoriteStatus);
        emit(TripLoaded(List.from(_allTrips), isGridView: isGrid));
        emit(TripError('Favori durumu güncellenemedi: $e'));
      }
    }
  }

  void _onToggleViewType(ToggleViewType event, Emitter<TripState> emit) {
    isGrid = !isGrid;
    emit(TripLoaded(List.from(_allTrips), isGridView: isGrid));
  }

  void _onApplyFilter(ApplyFilter event, Emitter<TripState> emit) {
    List<Trip> filtered = List.from(_allTrips);

    if (event.country != null && event.country!.isNotEmpty) {
      filtered = filtered
          .where(
            (trip) =>
                trip.country.toLowerCase() == event.country!.toLowerCase(),
          )
          .toList();
    }

    if (event.region != null && event.region!.isNotEmpty) {
      filtered = filtered
          .where(
            (trip) => trip.region.toLowerCase() == event.region!.toLowerCase(),
          )
          .toList();
    }

    if (event.category != null && event.category!.isNotEmpty) {
      filtered = filtered
          .where(
            (trip) =>
                trip.category.toLowerCase() == event.category!.toLowerCase(),
          )
          .toList();
    }

    if (event.dateRange != null) {
      filtered = filtered.where((trip) {
        final tripStart = DateTime.parse(trip.startDate);
        final tripEnd = DateTime.parse(trip.endDate);
        return tripEnd.isAfter(event.dateRange!.start) &&
            tripStart.isBefore(event.dateRange!.end);
      }).toList();
    }

    emit(TripLoaded(filtered, isGridView: isGrid));
  }
}
