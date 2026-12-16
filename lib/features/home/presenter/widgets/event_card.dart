import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/data/models/event_model.dart';
import 'package:evently/core/firebase_utils/firestore_utils.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventCard extends StatefulWidget {
  new({super.key, required this.event});
  EventModel event;

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    CategoryModel category = getCategoryByID(widget.event.categoryID, context);

    return Bounceable(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.eventDetails,
          arguments: widget.event,
        );
      },
      child: Container(
        clipBehavior: .hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.stroke(context)),
        ),
        child: Stack(
          alignment: .bottomStart,
          children: [
            settingsProvider.isDarkMode()
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: category.darkImg!,
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: category.lightImg!,
                  ),
            Positioned(
              top: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.background(context),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.stroke(context)),
                  ),
                  child: Text(
                    DateFormat('d MMM', Localizations.localeOf(context).languageCode).format(widget.event.date),
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.main(context),
                      fontWeight: .w600,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: .infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.background(context),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.stroke(context)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 15,
                      child: Text(
                        widget.event.desc,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.mainText(context),
                          fontWeight: .w500,
                        ),
                      ),
                    ),
                    Spacer(),
                    Expanded(
                      child: Bounceable(
                        onTap: () async {
                          setState(() {
                            widget.event.isFavorite = !widget.event.isFavorite;
                          });
                          await FireStoreServices.updateEvent(widget.event);
                        },
                        child: widget.event.isFavorite
                            ? Icon(
                                Icons.favorite,
                                size: 24,
                                color: AppColors.main(context),
                              )
                            : Icon(
                                Icons.favorite_border,
                                size: 24,
                                color: AppColors.main(context),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
