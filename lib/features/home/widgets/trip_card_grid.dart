import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/l10n/app_localizations.dart';
import '../bloc/trip_bloc.dart';
import '../bloc/trip_event.dart';
import '../models/trip_model.dart';

class TripGridView extends StatelessWidget {
  final List<Trip> trips;

  const TripGridView({super.key, required this.trips});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: trips.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final trip = trips[index];
        return TripGridCard(trip: trip);
      },
    );
  }
}

class TripGridCard extends StatefulWidget {
  final Trip trip;

  const TripGridCard({super.key, required this.trip});

  @override
  State<TripGridCard> createState() => _TripGridCardState();
}

class _TripGridCardState extends State<TripGridCard> {
  bool showMore = false;

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final localizations = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor,
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  trip.title,
                  style: AppTextStyles.bodyText1.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                icon: Icon(
                  trip.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: AppColors.primaryGreen,
                ),
                onPressed: () {
                  context.read<TripBloc>().add(ToggleFavorite(trip.id));
                },
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${trip.country}, ${trip.region}',
            style: AppTextStyles.bodyText2.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            '${localizations.categoryLabel}${trip.category}',
            style: AppTextStyles.bodyText2.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),

          GestureDetector(
            onTap: () {
              setState(() {
                showMore = !showMore;
              });
            },
            child: Text(
              showMore ? localizations.showLess : localizations.showMore,
              style: AppTextStyles.bodyText2.copyWith(
                color: AppColors.primaryGreen,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          if (showMore) ...[
            const SizedBox(height: 6),
            Expanded(
              child: Text(
                trip.description,
                style: AppTextStyles.bodyText2.copyWith(
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
                maxLines: showMore ? 5 : 2, // Limit description lines
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${localizations.datePrefix}${trip.startDate} - ${trip.endDate}',
              style: AppTextStyles.bodyText2.copyWith(
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
