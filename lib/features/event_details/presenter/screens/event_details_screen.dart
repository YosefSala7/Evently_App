import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/data/models/event_model.dart';
import 'package:evently/core/firebase_utils/firestore_utils.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/services/toast_services.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/widgets/app_icon_button.dart';
import 'package:evently/core/widgets/custome_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    EventModel event = ModalRoute.of(context)!.settings.arguments as EventModel;
    CategoryModel category = getCategoryByID(event.categoryID, context);
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.event_details,
        actions: [
          AppIconButton(
            icon: Assets.icons.editIcon.path,
            iconColor: AppColors.main(context),
            iconSize: 24,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.editEvent,
                arguments: event,
              );
            },
          ),
          SizedBox(width: 8),
          AppIconButton(
            icon: Assets.icons.trashIcon.path,
            iconSize: 24,
            onTap: () async {
              EasyLoading.show();
              await FireStoreServices.deleteEvent(event).then((value) {
                if (value) {
                  SnackBarSevices.showSuccessMeassage(
                    AppLocalizations.of(context)!.event_deleted_successfully,
                  );
                  Navigator.pop(context);
                } else {
                  SnackBarSevices.showErrorMeassage(
                    AppLocalizations.of(context)!.event_error_try_again,
                  );
                }
              });
              EasyLoading.dismiss();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 16,
          children: [
            Container(
              clipBehavior: .hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.stroke(context)),
              ),
              child: settingsProvider.isDarkMode()
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: category.darkImg!,
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: category.lightImg!,
                    ),
            ),
            Text(
              event.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.mainText(context),
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.inputs(context),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.stroke(context)),
              ),
              child: Row(
                spacing: 16,
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.background(context),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.stroke(context)),
                    ),
                    child: Assets.icons.calendarAdd.image(
                      width: 24,
                      color: AppColors.main(context),
                    ),
                  ),
                  Column(
                    spacing: 8,
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        DateFormat("d MMMM",Localizations.localeOf(context).languageCode).format(event.date),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.mainText(context),
                        ),
                      ),
                      Text(
                        event.time.format(context),
                        style: Theme.of(context).textTheme.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              spacing: 8,
              crossAxisAlignment: .start,
              children: [
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.mainText(context),
                  ),
                ),
                Container(
                  width: .infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.inputs(context),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.stroke(context)),
                  ),
                  child: Text(
                    event.desc,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColors.mainText(context),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}