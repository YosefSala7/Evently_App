import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/data/models/event_model.dart';
import 'package:flutter/material.dart';

class DataProvider extends ChangeNotifier {
  List<EventModel> events = [];
  void addEvent({
    required CategoryModel category,
    required String title,
    required String desc,
    required DateTime date,
    required TimeOfDay time,
    bool isFavorite = false,
  }) {
    events.add(
      EventModel(
        category: category,
        title: title,
        desc: desc,
        date: date,
        time: time,
      ),
    );
    notifyListeners();
  }

void editIsFavorite(EventModel event) {
  final index = events.indexWhere((e) => e.id == event.id);
  if (index == -1) return;
  events[index] = event.copyWith(isFavorite: !event.isFavorite);
  notifyListeners();
}
}
