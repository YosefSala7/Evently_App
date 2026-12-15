import 'package:flutter/material.dart';

class EventModel {
  static String get collectionName => "events";
  String? eventID;
  String categoryID;
  String title;
  String desc;
  DateTime date;
  TimeOfDay time;
  bool isFavorite;

  EventModel({
    this.eventID,
    required this.categoryID,
    required this.title,
    required this.desc,
    required this.date,
    required this.time,
    this.isFavorite = false,
  });

  factory EventModel.fromFireStore(Map<String, dynamic> json) {
    return EventModel(
      time: stringToTimeOfDay(json["time"]),
      isFavorite: json["isFavorite"],
      eventID: json["eventID"],
      categoryID: json["categoryID"],
      title: json["title"],
      desc: json["desc"],
      date: DateTime.fromMillisecondsSinceEpoch(json["date"]),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      "time": timeOfDayToString(time),
      "eventID": eventID,
      "categoryID": categoryID,
      "title": title,
      "desc": desc,
      "date": date.millisecondsSinceEpoch,
      "isFavorite": isFavorite,
    };
  }
}

// Convert TimeOfDay to String
String timeOfDayToString(TimeOfDay time) {
  final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.period == DayPeriod.am ? 'AM' : 'PM';

  return '$hour:$minute $period';
}

// Convert String to TimeOfDay
TimeOfDay stringToTimeOfDay(String time) {
  final parts = time.split(' ');
  final timeParts = parts[0].split(':');

  int hour = int.parse(timeParts[0]);
  final int minute = int.parse(timeParts[1]);

  if (parts[1] == 'PM' && hour != 12) {
    hour += 12;
  } else if (parts[1] == 'AM' && hour == 12) {
    hour = 0;
  }

  return TimeOfDay(hour: hour, minute: minute);
}
