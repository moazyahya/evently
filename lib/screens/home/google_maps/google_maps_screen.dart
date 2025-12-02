import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:geocoding/geocoding.dart';

class GoogleMapsScreen extends StatefulWidget {
  final double? initialLat;
  final double? initialLng;

  const GoogleMapsScreen({super.key, this.initialLat, this.initialLng});
  static const String routName = '/GoogleMapsScreen';

  @override
  State<GoogleMapsScreen> createState() => _GoogleMapsScreenState();
}

class _GoogleMapsScreenState extends State<GoogleMapsScreen> {
  loc.Location location = loc.Location();
  LatLng? initialLocation;
  LatLng? selectedLocation;
  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();

    if (widget.initialLat != null && widget.initialLng != null) {
      initialLocation = LatLng(widget.initialLat!, widget.initialLng!);
      selectedLocation = initialLocation;
      markers.add(
        Marker(
          markerId: MarkerId("selected-location"),
          position: initialLocation!,
        ),
      );
    } else {
      initializeMap();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: initialLocation == null
            ? Center(child: CircularProgressIndicator())
            : Stack(
                children: [
                  GoogleMap(
                    markers: markers,
                    onTap: (LatLng pos) {
                      setState(() {
                        selectedLocation = pos;
                        markers.clear();
                        markers.add(
                          Marker(
                            markerId: MarkerId("selected-location"),
                            position: pos,
                          ),
                        );
                      });
                    },
                    myLocationEnabled: true,
                    zoomGesturesEnabled: true,
                    scrollGesturesEnabled: true,
                    myLocationButtonEnabled: true,
                    initialCameraPosition: CameraPosition(
                      target: initialLocation!,
                      zoom: 12,
                    ),
                  ),
                  Positioned(
                    bottom: 80,
                    left: 20,
                    right: 20,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () async {
                        if (selectedLocation != null) {
                          List<Placemark> placemarks =
                              await placemarkFromCoordinates(
                                selectedLocation!.latitude,
                                selectedLocation!.longitude,
                              );
                          Placemark place = placemarks.first;

                          String address =
                              '${place.locality}, ${place.country}'; // المدينة + الدولة

                          Navigator.pop(context, {
                            'address': address,
                            'latitude': selectedLocation!.latitude,
                            'longitude': selectedLocation!.longitude,
                          });
                        } else {
                          Fluttertoast.showToast(
                            msg: AppLocalizations.of(context)!.selectLoc,
                          );
                        }
                      },
                      child: Text(
                        AppLocalizations.of(context)!.saveLoc,
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      color: AppColors.mainColor,
                      width: double.infinity,
                      height: 60,
                      child: Center(
                        child: Text(
                          AppLocalizations.of(context)!.tapToSelectLoc,
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Future<void> initializeMap() async {
    bool servicesEnabled = await location.serviceEnabled();
    if (!servicesEnabled) {
      servicesEnabled = await location.requestService();
      if (!servicesEnabled) return;
    }

    loc.PermissionStatus permissionStatus = await location.hasPermission();
    if (permissionStatus == loc.PermissionStatus.denied ||
        permissionStatus == loc.PermissionStatus.deniedForever) {
      permissionStatus = await location.requestPermission();
      if (permissionStatus != loc.PermissionStatus.granted) return;
    }

    final locationData = await location.getLocation();
    setState(() {
      initialLocation = LatLng(locationData.latitude!, locationData.longitude!);
      selectedLocation = initialLocation;
      markers.add(
        Marker(
          markerId: MarkerId("selected-location"),
          position: initialLocation!,
        ),
      );
    });
  }
}
