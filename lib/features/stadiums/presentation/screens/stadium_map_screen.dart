// features/stadiums/presentation/screens/stadium_map_screen.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:play_zone/features/stadiums/data/models/stadium_model.dart';
import 'package:play_zone/features/stadiums/presentation/widgets/custom_icon_button.dart';
import 'package:play_zone/features/stadiums/presentation/widgets/directions_info_widget.dart';
import 'package:play_zone/features/stadiums/presentation/widgets/stadium_info_card.dart';
import 'package:play_zone/utils/services/location_service.dart';

class StadiumMapScreen extends StatefulWidget {
  final StadiumModel stadium;

  const StadiumMapScreen({super.key, required this.stadium});

  @override
  State<StadiumMapScreen> createState() => _StadiumMapScreenState();
}

class _StadiumMapScreenState extends State<StadiumMapScreen> {
  late CameraPosition initialCameraPosition;
  late LocationService locationService;
  late GoogleMapController googleMapController;
  late LatLng userLocation;
  bool isShowStadiumInfo = true, isFirstDirction = true;
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};
  @override
  void initState() {
    super.initState();
    locationService = LocationService();
    startUserTracking();

    initialCameraPosition = CameraPosition(
      target: widget.stadium.latLng,
      zoom: 16,
    );

    addStadiumMarker();
  }

  addStadiumMarker() {
    final Marker marker = Marker(
      markerId: MarkerId(widget.stadium.name),
      position: widget.stadium.latLng,
    );
    markers.add(marker);
    setState(() {});
  }

  void startUserTracking() {
    locationService.checkPermissionAndGetLocation(
      onUserMoved: (position) {
        userLocation = LatLng(position.latitude, position.longitude);
        log("User Moved at current Location: $userLocation");
        updateUserMarker();
        if (!isFirstDirction) {
          getDirection();
        }
        setState(() {});
      },
    );
  }

  void updateUserMarker() {
    markers.removeWhere((m) => m.markerId.value == 'user');

    markers.add(
      Marker(
        markerId: const MarkerId('user'),
        position: userLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
    );
  }

  LatLngBounds getBounds(LatLng p1, LatLng p2) {
    return LatLngBounds(
      southwest: LatLng(
        p1.latitude < p2.latitude ? p1.latitude : p2.latitude,
        p1.longitude < p2.longitude ? p1.longitude : p2.longitude,
      ),
      northeast: LatLng(
        p1.latitude > p2.latitude ? p1.latitude : p2.latitude,
        p1.longitude > p2.longitude ? p1.longitude : p2.longitude,
      ),
    );
  }

  getDirection() {
    final Polyline route = Polyline(
      polylineId: PolylineId('${widget.stadium.name}route'),
      points: [
        LatLng(userLocation.latitude, userLocation.longitude),
        widget.stadium.latLng,
      ],
      color: Colors.green,
    );
    polylines.add(route);
    final bounds = getBounds(userLocation, widget.stadium.latLng);
    // googleMapController.animateCamera(
    //   CameraUpdate.newCameraPosition(
    //     CameraPosition(target: userLocation, zoom: 14),
    //   ),
    // );
    googleMapController.animateCamera(CameraUpdate.newLatLngBounds(bounds, 80));
    if (isFirstDirction) {
      googleMapController.animateCamera(CameraUpdate.zoomOut());
    }
    setState(() {});
  }

  @override
  void dispose() {
    locationService.stopTracking();
    googleMapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: initialCameraPosition,
            markers: markers,
            polylines: polylines,
            onMapCreated: (controller) {
              googleMapController = controller;
            },
          ),
          // Back Button
          if (!isFirstDirction)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: DirectionsInfoWidget(stadiumName: widget.stadium.name),
              ),
            ),
          // SafeArea(
          //   child: Padding(
          //     padding: const EdgeInsets.all(16),
          //     child: CustomIconButton(
          //       icon: Icons.arrow_back_ios_new,
          //       iconColor: Colors.black,

          //       onPressed: () => Navigator.pop(context),
          //     ),
          //   ),
          // ),

          // Bottom Info Card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              spacing: 16,
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16, bottom: 16),
                    child: CustomIconButton(
                      icon: Icons.my_location,
                      backgroundColor: Colors.blue,
                      onPressed: () {
                        googleMapController.animateCamera(
                          CameraUpdate.newLatLng(userLocation),
                        );
                      },
                    ),
                  ),
                ),
                if (isShowStadiumInfo)
                  StadiumInfoCard(
                    stadium: widget.stadium,
                    onDirectionsPressed: () {
                      getDirection();
                      setState(() {
                        isShowStadiumInfo = false;
                        isFirstDirction = false;
                      });
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
