import 'package:evently/common/network/events_services.dart';
import 'package:evently/models/event_model.dart';
import 'package:flutter/cupertino.dart';

class EventsProvider extends ChangeNotifier {
  List<EventModel> eventsList = [];
  String? errorMessage;
  bool isLoading = false;
  int selectedCat = 1;
  getAllEvents() async {
    try {
      isLoading = true;
      notifyListeners();
      eventsList = await EventsServices.getAllEvents();
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  getFilterEvents() async {
    try {
      isLoading = true;
      notifyListeners();
      eventsList = await EventsServices.getFilteredEvents(selectedCat);
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  editSelectedCat(int catId) async {
    if (catId == selectedCat) return;
    selectedCat = catId;
    notifyListeners();
    if (selectedCat == 1) {
      await getAllEvents();
      return;
    } else {
      await getFilterEvents();
    }
  }

  Future<void> updateEvent(EventModel updatedEvent) async {
    try {
      isLoading = true;
      notifyListeners();

      await EventsServices.updateEvent(updatedEvent);

      int index = eventsList.indexWhere((e) => e.id == updatedEvent.id);
      if (index != -1) {
        eventsList[index] = updatedEvent;
      }
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
