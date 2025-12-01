import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/event_card.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavTab extends StatefulWidget {
  const FavTab({super.key});

  @override
  State<FavTab> createState() => _FavTabState();
}

class _FavTabState extends State<FavTab> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CurrentAuthProvider>(context);
    List<EventModel> favEvents = provider.userModel?.favEvents ?? [];

    if (searchQuery.isNotEmpty) {
      favEvents = favEvents
          .where(
            (e) => e.title.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.search, color: AppColors.mainColor),
                  ),
                  hintStyle: TextStyle(
                    color: AppColors.mainColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                  hintText: AppLocalizations.of(context)!.searchForEvent,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.mainColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.mainColor),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
            ),

            Expanded(
              child: favEvents.isEmpty
                  ? Center(
                      child: Text(
                        AppLocalizations.of(context)!.noFavEvents,
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: favEvents.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: EventCard(eventModel: favEvents[index]),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
