import 'package:evently/common/network/auth_services.dart';
import 'package:evently/common/network/events_services.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:evently/screens/home/main_layer.dart';
import 'package:evently/screens/home/event_details/edit_event.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class EventDetail extends StatelessWidget {
  const EventDetail({super.key, required this.eventModel});
  static String routeName = '/eventDetails';

  final EventModel eventModel;

  @override
  Widget build(BuildContext context) {
    final CategoryModel category = CategoryModel.Categories.firstWhere(
      (e) => e.id == eventModel.categoryId,
    );

    // تحديد الموقع إذا موجود
    LatLng? selectedLocation;
    if (eventModel.latitude != null && eventModel.longitude != null) {
      selectedLocation = LatLng(eventModel.latitude!, eventModel.longitude!);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.eventDetails),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditEvent(eventModel: eventModel),
                ),
              );
            },
            child: Icon(Icons.edit_outlined, color: AppColors.mainColor),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () => showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  backgroundColor: AppColors.errorColor.withOpacity(0.9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.deleteCheck,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Theme.of(
                            context,
                          ).scaffoldBackgroundColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () async {
                          final provider = Provider.of<CurrentAuthProvider>(
                            context,
                            listen: false,
                          );
                          String uid = provider.userModel!.uid!;

                          try {
                            await EventsServices.deleteEvent(eventModel.id!);

                            await AuthServices.removeFavEvent(
                              uid,
                              eventModel.id!,
                            );

                            final updatedUser = await AuthServices.getUserInfo(
                              uid,
                            );
                            provider.setCurrentUser(updatedUser!);

                            Navigator.of(context).pop();

                            Fluttertoast.showToast(
                              msg: AppLocalizations.of(context)!.deleteSuccess,
                              backgroundColor: Colors.green,
                            );

                            Navigator.of(context).pushNamedAndRemoveUntil(
                              MainLayer.routname,
                              (route) => false,
                            );
                          } catch (e) {
                            Navigator.of(context).pop();
                            Fluttertoast.showToast(
                              msg: AppLocalizations.of(context)!.deleteFailed,
                              backgroundColor: Colors.red,
                            );
                          }
                        },
                        child: Text(
                          AppLocalizations.of(context)!.delete,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            child: Icon(Icons.delete_outline, color: AppColors.errorColor),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                category.designPath!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              eventModel.title,
              style: TextStyle(
                color: AppColors.mainColor,
                fontWeight: FontWeight.w500,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 64,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.mainColor),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppColors.mainColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.calendar_month,
                        color: Theme.of(context).scaffoldBackgroundColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        eventModel.date.substring(
                          0,
                          eventModel.date.length - 6,
                        ),
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        eventModel.date.substring(eventModel.date.length - 5),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Container للخريطة أو اسم البلد
            Container(
              width: double.infinity,
              height: 361,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.mainColor),
                borderRadius: BorderRadius.circular(16),
              ),
              child: selectedLocation != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: selectedLocation,
                          zoom: 12,
                        ),
                        markers: {
                          Marker(
                            markerId: MarkerId("selected-location"),
                            position: selectedLocation,
                          ),
                        },
                        myLocationEnabled: false,
                        zoomGesturesEnabled: false,
                        scrollGesturesEnabled: false,
                        rotateGesturesEnabled: false,
                        tiltGesturesEnabled: false,
                      ),
                    )
                  : Center(
                      child: Text(
                        eventModel.location ?? "No location selected",
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
            ),

            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.description,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              eventModel.des,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
