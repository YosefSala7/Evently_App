import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/data/models/event_model.dart';
import 'package:evently/core/firebase_utils/firestore_utils.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/services/toast_services.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/core/widgets/app_text_field.dart';
import 'package:evently/core/widgets/custome_app_bar.dart';
import 'package:evently/features/home/presenter/widgets/tab_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatefulWidget {
  const new({super.key});
  @override
  State<EditEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<EditEventScreen> {
  bool isInit = false;
  int currentIndex = 0;
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descController = TextEditingController();
  late DateTime selectedDate;
  late TimeOfDay selectedTime;
  late List<CategoryModel> categories;
  late EventModel event;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isInit) {
      categories = getCategories(context).getRange(1, 6).toList();
      event = ModalRoute.of(context)!.settings.arguments as EventModel;
      currentIndex = categories.indexWhere((element) {
        return element.id == event.categoryID;
      });
      titleController.text = event.title;
      descController.text = event.desc;
      selectedDate = event.date;
      selectedTime = event.time;
    }
    isInit = true;
  }

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      appBar: CustomAppBar(title: AppLocalizations.of(context)!.edit_event),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            spacing: 16,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  clipBehavior: .hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.stroke(context)),
                  ),
                  child: settingsProvider.isDarkMode()
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: categories[currentIndex].darkImg!,
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: categories[currentIndex].lightImg!,
                        ),
                ),
              ),
              DefaultTabController(
                initialIndex: 0,
                length: categories.length,
                child: Column(
                  children: [
                    TabBar(
                      indicator: BoxDecoration(),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      tabAlignment: TabAlignment.start,
                      labelPadding: EdgeInsets.symmetric(horizontal: 4),
                      onTap: (index) {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      isScrollable: true,
                      dividerHeight: 0,
                      tabs: categories.map((category) {
                        return TabCard(
                          category: category,
                          isSelected:
                              currentIndex == categories.indexOf(category),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: .start,
                        spacing: 8,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.title,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppColors.mainText(context),
                                  fontWeight: .w600,
                                ),
                          ),
                          CustomTextField(
                            hintText: AppLocalizations.of(context)!.event_title,
                            controller: titleController,
                            validator: (value) {
                              String content = value?.trim() ?? "";
                              if (content.isEmpty) {
                                return AppLocalizations.of(context)!.required_field;
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: .start,
                        spacing: 8,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.description,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppColors.mainText(context),
                                  fontWeight: .w600,
                                ),
                          ),
                          CustomTextField(
                            controller: descController,
                            validator: (value) {
                              String content = value?.trim() ?? "";
                              if (content.isEmpty) {
                                return AppLocalizations.of(context)!.required_field;
                              }
                              return null;
                            },
                            hintText: AppLocalizations.of(context)!.event_description,
                            maxLines: 5,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  spacing: 4,
                  children: [
                    Assets.icons.calendarAdd.image(
                      width: 24,
                      color: AppColors.main(context),
                    ),
                    Text(
                      AppLocalizations.of(context)!.event_date,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.mainText(context),
                        fontWeight: .w600,
                      ),
                    ),
                    Spacer(),
                    Bounceable(
                      onTap: () {
                        pickDate();
                      },
                      child: Text(
                        DateFormat.yMMMd().format(selectedDate).toString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.main(context),
                          decoration: .underline,
                          decorationColor: AppColors.main(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  spacing: 4,
                  children: [
                    Assets.icons.clock.image(
                      width: 24,
                      color: AppColors.main(context),
                    ),
                    Text(
                      AppLocalizations.of(context)!.event_time,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.mainText(context),
                        fontWeight: .w600,
                      ),
                    ),
                    Spacer(),
                    Bounceable(
                      onTap: () {
                        pickTime();
                      },
                      child: Text(
                        selectedTime.format(context),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.main(context),
                          decoration: .underline,
                          decorationColor: AppColors.main(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: AppElevatedButton(
                  title: AppLocalizations.of(context)!.update_event,
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      EasyLoading.show();
                      event.categoryID = categories[currentIndex].id;
                      event.date = selectedDate;
                      event.time = selectedTime;
                      event.title = titleController.text;
                      event.desc = descController.text;

                      await FireStoreServices.updateEvent(event).then((value) {
                        if (value) {
                          EasyLoading.dismiss();
                          SnackBarSevices.showSuccessMeassage(
                          AppLocalizations.of(context)!.event_updated_successfully,
                          );
                        } else {
                          EasyLoading.dismiss();
                          SnackBarSevices.showErrorMeassage(
                            AppLocalizations.of(context)!.event_hasnt_updated,
                          );
                        }
                      });
                      Navigator.pop(context);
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

  Future<void> pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null && mounted) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> pickTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null && mounted) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }
}
