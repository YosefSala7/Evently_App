import 'package:evently/core/data/models/event_model.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  String id;
  Image? lightImg;
  Image? darkImg;
  Image iconImg;
  String title;
  CategoryModel({
    required this.id,
    this.darkImg,
    required this.iconImg,
    this.lightImg,
    required this.title,
  });
}

List<CategoryModel> getCategories(BuildContext context) {
  final loc = AppLocalizations.of(context);
  return [
    CategoryModel(
      id: "all",
      iconImg: Assets.icons.allCategoryOutlined.image(width: 24, height: 24),
      title: loc?.all ?? "",
    ),
    CategoryModel(
      id: "birthday",
      darkImg: Assets.images.categories.birthdayDark.image(),
      iconImg: Assets.icons.birthdayCategory.image(width: 24, height: 24),
      lightImg: Assets.images.categories.birthdayLight.image(),
      title: loc?.birthday ?? "",
    ),
    CategoryModel(
      id: "book_club",
      darkImg: Assets.images.categories.bookClubDark.image(),
      iconImg: Assets.icons.bookClubCategory.image(width: 24, height: 24),
      lightImg: Assets.images.categories.bookClubLight.image(),
      title: loc?.book_club ?? "",
    ),
    CategoryModel(
      id: "exhibition",
      darkImg: Assets.images.categories.exhibitionDark.image(),
      iconImg: Assets.icons.exhibition.image(width: 24, height: 24),
      lightImg: Assets.images.categories.exhibitionLight.image(),
      title: loc?.exhibition ?? "",
    ),
    CategoryModel(
      id: "meeting",
      darkImg: Assets.images.categories.meetingDark.image(),
      iconImg: Assets.icons.meeting.image(width: 24, height: 24),
      lightImg: Assets.images.categories.meetingLight.image(),
      title: loc?.meeting ?? "",
    ),
    CategoryModel(
      id: "sport",
      darkImg: Assets.images.categories.sportDark.image(),
      iconImg: Assets.icons.sportsCategory.image(width: 24, height: 24),
      lightImg: Assets.images.categories.sportLight.image(),
      title: loc?.sports ?? "",
    ),
  ];
}

CategoryModel getCategoryByID(String ID, BuildContext context) {
  List<CategoryModel> categories = getCategories(context);
  return categories.firstWhere((element) => element.id == ID);
}

List<EventModel> filterEvents({
  required String categoryID,
  required List<EventModel> allEvents,
}) {
  if (categoryID == "all") return allEvents;
  return allEvents
      .where((element) => element.categoryID == categoryID)
      .toList();
}
