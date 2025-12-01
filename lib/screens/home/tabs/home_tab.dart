import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:evently/common/widgets/home_header.dart';
import 'package:evently/common/widgets/card_details.dart';
import 'package:evently/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatelessWidget {
  HomeTab({super.key});
  static String routeName = '/homeTab';

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EventsProvider()..getAllEvents(),
      child: Consumer<EventsProvider>(
        builder: (context, value, _) {
          return Column(
            children: [
              HomeHeader(),
              if (value.isLoading)
                Expanded(child: Center(child: CircularProgressIndicator()))
              else if (value.errorMessage != null)
                Expanded(
                  child: Center(
                    child: Column(
                      children: [
                        Text(value.errorMessage!),
                        CustomMainButton(text: 'Refresh', onPressed: () {}),
                      ],
                    ),
                  ),
                )
              else
                Expanded(child: CardsDetails(events: value.eventsList)),
            ],
          );
        },
      ),
    );
  }
}
