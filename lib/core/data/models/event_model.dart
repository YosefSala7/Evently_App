import 'package:evently/core/data/models/category_model.dart';
import 'package:flutter/material.dart';

class EventModel {
  CategoryModel category;
  String title;
  String desc;
  DateTime date;
  TimeOfDay time;
  bool isFavorite;

  EventModel({
    required this.category,
    required this.title,
    required this.desc,
    required this.date,
    required this.time,
    this.isFavorite = false,
  });
}

List<EventModel> events = [];
