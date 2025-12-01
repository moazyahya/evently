import 'package:evently/common/network/events_services.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationTab extends StatefulWidget {
  const LocationTab({super.key});

  @override
  State<LocationTab> createState() => _LocationTabState();
}

class _LocationTabState extends State<LocationTab> {
  List<EventModel> events = [];
  Set<Marker> markers = {};
  bool isLoading = true;

  String? selectedEventId; // لتحديد الكارد المختار
  ScrollController listController = ScrollController(); // للتحريك

  @override
  void initState() {
    super.initState();
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    try {
      List<EventModel> fetchedEvents = await EventsServices.getAllEvents();

      setState(() {
        events = fetchedEvents;

        markers = events
            .where((e) => e.latitude != null && e.longitude != null)
            .map(
              (e) => Marker(
                markerId: MarkerId(e.id ?? e.title),
                position: LatLng(e.latitude!, e.longitude!),
                icon: BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueAzure,
                ),
                infoWindow: InfoWindow(title: e.title),
                onTap: () {
                  setState(() {
                    selectedEventId = e.id;
                  });

                  // نقل الليست فيو للعنصر المختار
                  int index = events.indexWhere((ev) => ev.id == e.id);

                  if (index != -1) {
                    listController.animateTo(
                      index * 330, // حجم الكارد + spacing
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            )
            .toSet();

        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: markers.isNotEmpty
                        ? markers.first.position
                        : LatLng(30.0444, 31.2357),
                    zoom: 12,
                  ),
                  markers: markers,
                  zoomGesturesEnabled: true,
                  scrollGesturesEnabled: true,
                ),

                /// --------- EVENTS LIST ---------
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      height: 110,
                      child: ListView.separated(
                        controller: listController,
                        scrollDirection: Axis.horizontal,
                        itemCount: events.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          EventModel event = events[index];

                          String catImagePath =
                              CategoryModel.Categories.firstWhere(
                                (cat) => cat.id == event.categoryId,
                                orElse: () => CategoryModel.Categories.first,
                              ).designPath!;

                          bool isSelected = selectedEventId == event.id;

                          return Container(
                            width: 320,
                            height: 94,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.mainColor.withOpacity(0.1)
                                  : Colors.white,
                              border: Border.all(color: AppColors.mainColor),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    catImagePath,
                                    width: 138,
                                    height: 78,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          event.title,
                                          style: TextStyle(
                                            color: AppColors.mainColor,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Image.asset(
                                              Assets
                                                  .icons
                                                  .locationIconUnselected
                                                  .path,
                                              color: Theme.of(
                                                context,
                                              ).hoverColor,
                                            ),
                                            SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                event.location ?? '',
                                                style: TextStyle(
                                                  color: Theme.of(
                                                    context,
                                                  ).hoverColor,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 35),
                  ],
                ),
              ],
            ),
    );
  }
}
