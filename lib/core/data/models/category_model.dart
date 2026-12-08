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

