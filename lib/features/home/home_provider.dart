import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:khubaib_app/cores/helper/constant.dart';
import 'package:location/location.dart';

class HomeProvider with ChangeNotifier {
  int activeCategoryIndex = 0;
  void updateActiveCategoryIndex(int index) {
    activeCategoryIndex = index;
    notifyListeners();
  }

  List<String> categoriesStrings = [
    "food",
    "clothes",
    "medicine",
    "education",
    "disaster",
    "disaster"
  ];
  List<Widget> iconsList = [
    Image.asset(imgFood),
    Image.asset(imgClothes),
    Image.asset(imgMedicine),
    Image.asset(imgEducation),
    Image.asset(imgDisaster),
    Image.asset(imgDisaster),
  ];
  bool mapLoader = true;

  void updateLoader5seconds() {
    Future.delayed(const Duration(seconds: 2), () {
      mapLoader = false;
      notifyListeners();
    });
  }

  Location locationController = Location();
  Completer<GoogleMapController> mapController =
      Completer<GoogleMapController>();
  static const LatLng headOfficeCoordinates =
      LatLng(33.651150240870216, 73.03653343834314);
  static const LatLng rumihostelH8 =
      LatLng(33.68089834744944, 73.06055423834438);
  LatLng? userCurrentPosition = null;

  Future<void> getLocationUpdates() async {
    bool serviceEnabled;
    PermissionStatus permissionStatus;
    serviceEnabled = await locationController.serviceEnabled();
    if (serviceEnabled) {
      serviceEnabled = await locationController.requestService();
    } else {
      return;
    }
    permissionStatus = await locationController.hasPermission();
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await locationController.requestPermission();
      if (permissionStatus != PermissionStatus.granted) {
        return;
      }
    }
    locationController.onLocationChanged
        .listen((LocationData currentLocationData) {
      if (currentLocationData.latitude != null &&
          currentLocationData.longitude != null) {
        userCurrentPosition = LatLng(
            currentLocationData.latitude!, currentLocationData.longitude!);
        debugPrint("user location : $userCurrentPosition");
        // cameraToPosition(headOfficeCoordinates);
      }
    });
    notifyListeners();
  }

  Future<void> cameraToPosition(LatLng position) async {
    GoogleMapController googleMapController = await mapController.future;
    CameraPosition newCameraPosition =
        CameraPosition(target: position, zoom: 12);
    await googleMapController
        .animateCamera(CameraUpdate.newCameraPosition(newCameraPosition));
  }

// Future<List<LatLng>> getPolylinePoints() async {
  //   List<LatLng> polylineCoordinates = [];
  //   PolylinePoints polylinePoints = PolylinePoints();
  //   PolylineResult polylineResult =
  //       await polylinePoints.getRouteBetweenCoordinates(
  //           request: PolylineRequest(
  //               origin:
  //                   PointLatLng(rumihostelH8.latitude, rumihostelH8.longitude),
  //               destination: PointLatLng(headOfficeCoordinates.latitude,
  //                   headOfficeCoordinates.longitude),
  //               mode: TravelMode.driving),
  //           googleApiKey: googleAPIkey);
  //   if (polylineResult.points.isNotEmpty) {
  //     polylineResult.points.forEach((point) {
  //       polylineCoordinates.add(LatLng(point.latitude, point.longitude));
  //     });
  //   } else {
  //     debugPrint("Error in Polyline : ${polylineResult.errorMessage}");
  //   }
  //   return polylineCoordinates;
  // }
}
