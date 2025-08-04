import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/features/home/screens/filter_modal.dart';
import 'package:tripnest/features/home/widgets/filter_button.dart';
import 'package:tripnest/l10n/app_localizations.dart';
import '../bloc/trip_bloc.dart';
import '../bloc/trip_event.dart';
import '../bloc/trip_state.dart';
import '../widgets/trip_card_grid.dart';
import '../widgets/trip_card_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    localizations.homeTitle,
                    style: AppTextStyles.headline1.copyWith(
                      fontSize: 24,
                      color: Theme.of(context).textTheme.headlineLarge?.color,
                    ),
                  ),
                  BlocBuilder<TripBloc, TripState>(
                    builder: (context, state) {
                      bool isGrid = false;
                      if (state is TripLoaded) isGrid = state.isGridView;
                      return ElevatedButton(
                        onPressed: () {
                          context.read<TripBloc>().add(ToggleViewType());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.onPrimary,
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.onSurface,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                        child: Text(
                          isGrid
                              ? localizations.listView
                              : localizations.gridView,
                          style: AppTextStyles.bodyText2.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.02),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onPrimary,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).shadowColor,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (query) {
                          context.read<TripBloc>().add(
                            LoadTrips(searchQuery: query),
                          );
                        },
                        decoration: InputDecoration(
                          hintText: localizations.searchTravel,
                          hintStyle: AppTextStyles.bodyText2.copyWith(
                            color: Theme.of(context).hintColor,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withOpacity(0.7),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        style: AppTextStyles.bodyText1.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: size.width * 0.02),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => const FilterModal(),
                      );
                    },
                    child: const FilterButton(),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.02),

              Expanded(
                child: BlocBuilder<TripBloc, TripState>(
                  builder: (context, state) {
                    if (state is TripLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is TripLoaded) {
                      if (state.trips.isEmpty) {
                        return Center(child: Text(localizations.noResults));
                      }
                      return state.isGridView
                          ? TripGridView(trips: state.trips)
                          : TripListView(trips: state.trips);
                    } else if (state is TripError) {
                      return Center(child: Text(state.message));
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
