import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MainMapDeshbord extends StatefulWidget {
  const MainMapDeshbord({super.key});

  @override
  State<MainMapDeshbord> createState() => _MainMapDeshbordState();
}

class _MainMapDeshbordState extends State<MainMapDeshbord> {
  GoogleMapController? mapController;

  LatLng currentPosition = const LatLng(28.6139, 77.2090);
  LatLng? destinationPosition;

  String currentAddress = "Finding location...";
  String destinationAddress = "";

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<String> getAddressFromLatLng() async {
    List<Placemark> placemarks = await placemarkFromCoordinates(
      currentPosition.latitude,
      currentPosition.longitude,
    );
    Placemark place = placemarks.first;
    return "${place.name}, ${place.locality}, ${place.administrativeArea}";
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) return;

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        currentPosition = LatLng(position.latitude, position.longitude);
      });

      String address = await getAddressFromLatLng();

      setState(() {
        currentAddress = address;
      });

      mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(currentPosition, 16),
      );
    } catch (e) {
      debugPrint(e.toString());
      setState(() {
        currentAddress = "Location unavailable";
      });
    }
  }

  Future<void> _showDestinationDialog() async {
    TextEditingController controller = TextEditingController();

    String? result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Enter Destination"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "India Gate"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text("Search"),
            ),
          ],
        );
      },
    );

    if (result == null || result.isEmpty) return;

    try {
      List<Location> locations = await locationFromAddress(result);

      if (locations.isNotEmpty) {
        Location location = locations.first;
        LatLng destination = LatLng(location.latitude, location.longitude);

        setState(() {
          destinationAddress = result;
          destinationPosition = destination;
        });

        mapController?.animateCamera(
          CameraUpdate.newLatLngZoom(destination, 15),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Destination not found")));
      }
    }
  }

  Set<Marker> _markers() {
    Set<Marker> markers = {
      Marker(
        markerId: const MarkerId("current_location"),
        position: currentPosition,
        infoWindow: const InfoWindow(title: "Current Location"),
      ),
    };

    if (destinationPosition != null) {
      markers.add(
        Marker(
          markerId: const MarkerId("destination"),
          position: destinationPosition!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: InfoWindow(title: destinationAddress),
        ),
      );
    }

    return markers;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Map")),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.hybrid,
            initialCameraPosition: CameraPosition(
              target: currentPosition,
              zoom: 14,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
            markers: _markers(),
            onMapCreated: (controller) {
              mapController = controller;
            },
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 15),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.my_location, color: Colors.blue),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Pickup",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              // ✅ Fixed: was `${currentPositio}` (typo + wrong variable)
                              Text(
                                currentAddress,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 12),

                    InkWell(
                      onTap: _showDestinationDialog,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on, color: Colors.red),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                destinationAddress.isEmpty
                                    ? "Where are you going?"
                                    : destinationAddress,
                              ),
                            ),
                            const Icon(Icons.search),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
