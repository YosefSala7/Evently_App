import 'package:evently/core/data/models/event_model.dart';
import 'package:evently/core/firebase_utils/firestore_utils.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/widgets/app_text_field.dart';
import 'package:evently/features/home/presenter/widgets/event_card.dart';
import 'package:flutter/material.dart';

class FavoriteView extends StatefulWidget {
  const FavoriteView({super.key});

  @override
  State<FavoriteView> createState() => _FavoriteViewState();
}

class _FavoriteViewState extends State<FavoriteView> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              CustomTextField(
                hintText: AppLocalizations.of(context)!.search_for_event,
                prefixIcon: Assets.icons.search.image(width: 24),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.trim().toLowerCase();
                  });
                },
              ),
              StreamBuilder(
                stream: FireStoreServices.getStreamFavorite(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Text(snapshot.error.toString());
                  }
                  List<EventModel> eventsList = snapshot.data!.docs.map((e) {
                    return e.data();
                  }).toList();

                  if (searchQuery.isNotEmpty) {
                    eventsList = eventsList.where((event) {
                      return event.title.toLowerCase().contains(searchQuery) || event.desc.toLowerCase().contains(searchQuery);
                    }).toList();
                  }

                  if (eventsList.isEmpty) {
                    return Text(AppLocalizations.of(context)!.no_events_yet);
                  }
                  return Expanded(
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return const SizedBox(height: 16);
                      },
                      itemCount: eventsList.length,
                      itemBuilder: (context, index) {
                        return EventCard(event: eventsList[index]);
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
