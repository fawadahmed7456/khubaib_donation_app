import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:khubaib_app/cores/widgets/loader_view.dart';
import 'package:khubaib_app/features/home/home_provider.dart';
import 'package:provider/provider.dart';

class SearchMap extends StatefulWidget {
  const SearchMap({super.key});

  @override
  State<SearchMap> createState() => _SearchMapState();
}

class _SearchMapState extends State<SearchMap> {
  @override
  void initState() {
    super.initState();
    // Provider.of<HomeProvider>(context, listen: false).getLocationUpdates();
    Provider.of<HomeProvider>(context, listen: false).updateLoader5seconds();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, HomeProvider home, child) => Scaffold(
        body: home.mapLoader == true
            ? const Center(child: LoaderView())
            : GoogleMap(
                onMapCreated: ((GoogleMapController controller) =>
                    home.mapController.complete(controller)),
                initialCameraPosition: const CameraPosition(
                    target: HomeProvider.headOfficeCoordinates, zoom: 13),
                markers: {
                  const Marker(
                      markerId: MarkerId("khubaib"),
                      icon: BitmapDescriptor.defaultMarker,
                      position: HomeProvider.headOfficeCoordinates,
                      infoWindow: InfoWindow(title: "Khubaib HeadOffice")),
                },
              ),
      ),
    );
  }
}
