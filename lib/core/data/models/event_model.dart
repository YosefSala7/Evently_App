import 'package:evently/core/data/models/category_model.dart';
import 'package:flutter/material.dart';

class EventModel {
  static int counter = 0;
  late int id;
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
  }) {
    id = ++counter;
  }

  EventModel copyWith({
    int? id,
    CategoryModel? category,
    String? title,
    String? desc,
    DateTime? date,
    TimeOfDay? time,
    bool? isFavorite,
  }) {
    return EventModel(
      category: category ?? this.category,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      date: date ?? this.date,
      time: time ?? this.time,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

List<EventModel> events = [];
