import 'package:evently/common/widgets/event_card.dart';
import 'package:evently/models/event_model.dart';
import 'package:flutter/material.dart';

class CardsDetails extends StatefulWidget {
  const CardsDetails({super.key, required this.events});
  final List<EventModel> events;
  @override
  State<CardsDetails> createState() => _CardsDetailsState();
}

Widget icon = Icon(Icons.favorite_border);

class _CardsDetailsState extends State<CardsDetails> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemCount: widget.events.length,
      itemBuilder: (context, index) {
        return EventCard(eventModel: widget.events[index]);
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 16);
      },
    );
  }
}
