import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  Image? lightImg;
  Image? darkImg;
  Image iconImg;
  String title;
  CategoryModel({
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
      iconImg: Assets.icons.allCategoryOutlined.image(width: 24, height: 24),
      title: loc?.all ?? "",
    ),
    CategoryModel(
      darkImg: Assets.images.categories.birthdayDark.image(),
      iconImg: Assets.icons.birthdayCategory.image(width: 24, height: 24),
      lightImg: Assets.images.categories.birthdayLight.image(),
      title: loc?.birthday ?? "",
    ),
    CategoryModel(
      darkImg: Assets.images.categories.bookClubDark.image(),
      iconImg: Assets.icons.bookClubCategory.image(width: 24, height: 24),
      lightImg: Assets.images.categories.bookClubLight.image(),
      title: loc?.book_club ?? "",
    ),
    CategoryModel(
      darkImg: Assets.images.categories.exhibitionDark.image(),
      iconImg: Assets.icons.exhibition.image(width: 24, height: 24),
      lightImg: Assets.images.categories.exhibitionLight.image(),
      title: loc?.exhibition ?? "",
    ),
    CategoryModel(
      darkImg: Assets.images.categories.meetingDark.image(),
      iconImg: Assets.icons.meeting.image(width: 24, height: 24),
      lightImg: Assets.images.categories.meetingLight.image(),
      title: loc?.meeting ?? "",
    ),
    CategoryModel(
      darkImg: Assets.images.categories.sportDark.image(),
      iconImg: Assets.icons.sportsCategory.image(width: 24, height: 24),
      lightImg: Assets.images.categories.sportLight.image(),
      title: loc?.sports ?? "",
    ),
  ];
}