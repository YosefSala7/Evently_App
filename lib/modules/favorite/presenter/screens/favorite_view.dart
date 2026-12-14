import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/data/models/event_model.dart';
import 'package:evently/core/firebase_utils/firestore_utils.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/widgets/app_text_field.dart';
import 'package:evently/modules/home/presenter/manager/data_provider.dart';
import 'package:evently/modules/home/presenter/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = getCategories(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              CustomTextField(
                hintText: "Search for event",
                prefixIcon: Assets.icons.search.image(width: 24),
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

                  if (eventsList.isEmpty) {
                    return Text("No Events Yet");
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
