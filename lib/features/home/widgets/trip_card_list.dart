import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/l10n/app_localizations.dart';
import '../bloc/trip_bloc.dart';
import '../bloc/trip_event.dart';
import '../models/trip_model.dart';

class TripListView extends StatelessWidget {
  final List<Trip> trips;

  const TripListView({super.key, required this.trips});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return TripListCard(trip: trips[index]);
      },
    );
  }
}

class TripListCard extends StatefulWidget {
  final Trip trip;

  const TripListCard({super.key, required this.trip});

  @override
  State<TripListCard> createState() => _TripListCardState();
}

class _TripListCardState extends State<TripListCard> {
  bool showMore = false;

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final localizations = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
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
                    fontSize: 16,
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
          Text(
            '${trip.country}, ${trip.region}',
            style: AppTextStyles.bodyText2.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            '${localizations.categoryLabel}${trip.category}',
            style: AppTextStyles.bodyText2.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          GestureDetector(
            onTap: () {
              setState(() {
                showMore = !showMore;
              });
            },
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                showMore ? localizations.showLess : localizations.showMore,
                style: AppTextStyles.bodyText2.copyWith(
                  color: AppColors.primaryGreen,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          if (showMore) ...[
            const SizedBox(height: 6),
            Text(
              trip.description,
              style: AppTextStyles.bodyText2.copyWith(
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
              maxLines: showMore ? 5 : 2, // Limit description lines
              overflow: TextOverflow.ellipsis,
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
