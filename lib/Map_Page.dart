import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

import 'Dashboard_Page.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late GoogleMapController _mapController;
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};

  /// 🏠 พิกัดบ้าน (Safe Zone)
  static const LatLng homeLatLng = LatLng(13.806367, 100.502820);

  /// 👴 ตำแหน่งผู้สูงอายุ (เริ่มที่บ้าน)
  LatLng _currentUserLatLng = homeLatLng;

  /// 📏 รัศมี Safe Zone (เมตร)
  static const double safeRadius = 50;

  /// 📝 ประวัติพื้นที่ไม่ปลอดภัย (DEMO)
  final List<UnsafeLocation> unsafeLogs = [];

  /// ตัวอย่างสถานที่จริง (ชื่อ + LatLng)
  final List<RealPlace> realPlaces = [
    RealPlace('ร้านตัดผม', LatLng(13.806400, 100.502900)),
    RealPlace('ร้านข้าวมันไก่', LatLng(13.806200, 100.503000)),
    RealPlace('สวนสาธารณะ', LatLng(13.806500, 100.502700)),
  ];

  @override
  void initState() {
    super.initState();
    _setupSafeZone();
    _updateUserMarker(_currentUserLatLng);
  }

  /// 🟢 Safe Zone + บ้าน
  void _setupSafeZone() {
    _markers.add(
      const Marker(
        markerId: MarkerId('home'),
        position: homeLatLng,
        infoWindow: InfoWindow(
          title: 'บ้านเลขที่ 40/8',
          snippet: 'ต.บางกรวย อ.บางกรวย จ.นนทบุรี',
        ),
      ),
    );

    _circles.add(
      const Circle(
        circleId: CircleId('safeZone'),
        center: homeLatLng,
        radius: safeRadius,
        fillColor: Color.fromARGB(50, 0, 200, 0),
        strokeColor: Colors.green,
        strokeWidth: 2,
      ),
    );
  }

  /// 👤 Marker ผู้สูงอายุ (ตัวเดียว)
  void _updateUserMarker(LatLng position) {
    _markers.removeWhere((m) => m.markerId.value == 'user');
    _markers.add(
      Marker(
        markerId: const MarkerId('user'),
        position: position,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        infoWindow: const InfoWindow(title: 'ผู้สูงอายุ'),
      ),
    );
  }

  /// 🔍 ตรวจ Safe Zone + หา nearest place
  void _checkSafeZoneAndNearestPlace(LatLng position) {
    final distance = Geolocator.distanceBetween(
      position.latitude,
      position.longitude,
      homeLatLng.latitude,
      homeLatLng.longitude,
    );

    if (distance > safeRadius) {
      // หา nearest place
      RealPlace nearest = realPlaces.first;
      double minDist = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        nearest.latLng.latitude,
        nearest.latLng.longitude,
      );

      for (var place in realPlaces) {
        final d = Geolocator.distanceBetween(
          position.latitude,
          position.longitude,
          place.latLng.latitude,
          place.latLng.longitude,
        );
        if (d < minDist) {
          minDist = d;
          nearest = place;
        }
      }

      // บันทึก log
      unsafeLogs.add(
        UnsafeLocation(
          position: position,
          time: DateTime.now(),
          nearestPlaceName: nearest.name,
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠️ ออกจาก Safe Zone ใกล้: ${nearest.name}'),
          backgroundColor: Colors.red,
        ),
      );

      setState(() {});
    }
  }

  /// 🚶‍♂️ ขยับ Marker แบบเนียน
  Future<void> _moveMarkerSmoothly(LatLng target) async {
    const int steps = 30;
    const Duration stepDuration = Duration(milliseconds: 50);

    double latDiff = (target.latitude - _currentUserLatLng.latitude) / steps;
    double lngDiff = (target.longitude - _currentUserLatLng.longitude) / steps;

    for (int i = 0; i < steps; i++) {
      _currentUserLatLng = LatLng(
        _currentUserLatLng.latitude + latDiff,
        _currentUserLatLng.longitude + lngDiff,
      );

      setState(() {
        _updateUserMarker(_currentUserLatLng);
      });

      _mapController.animateCamera(CameraUpdate.newLatLng(_currentUserLatLng));

      await Future.delayed(stepDuration);
    }

    // ตรวจ Safe Zone หลังขยับ
    _checkSafeZoneAndNearestPlace(_currentUserLatLng);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFE4F4FF),
        // ปุ่มย้อนกลับซ้าย
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blue),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 18,
                color: Colors.blue,
              ),
            ),
          ),
        ),
        // ปุ่มทางขวา
        actions: [
          // ปุ่มโทรออก (ตรง ๆ ไม่มีวงกลม)
          IconButton(
            onPressed: () {
              // TODO: ใส่ logic โทรออก
              // _callNumber();
            },
            icon: const Icon(Icons.phone, color: Colors.blue, size: 37),
          ),
          // ปุ่มวิดีโอคอล (ตรง ๆ ไม่มีวงกลม)
          IconButton(
            onPressed: () {
              // TODO: ใส่ logic วิดีโอคอล
            },
            icon: const Icon(Icons.videocam, color: Colors.blue, size: 37),
          ),
          const SizedBox(width: 8), // เว้นขอบขวาเล็กน้อย
        ],
        centerTitle: true,
      ),

      backgroundColor: const Color(0xFFE4F4FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔹 Header
                Row(
                  children: const [
                    Expanded(
                      child: Text(
                        "ตำแหน่ง",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const Text(
                  "ติดตามตำแหน่งผู้สูงอายุแบบเรียลไทม์",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),

                /// 🗺️ Google Map
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: GoogleMap(
                      initialCameraPosition: const CameraPosition(
                        target: homeLatLng,
                        zoom: 19,
                      ),
                      onMapCreated: (controller) {
                        _mapController = controller;
                      },

                      /// แตะ Map → ผู้สูงอายุขยับ
                      onTap: (LatLng targetLatLng) {
                        _moveMarkerSmoothly(targetLatLng);
                      },

                      markers: _markers,
                      circles: _circles,
                      myLocationEnabled: false,
                      myLocationButtonEnabled: false,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// 📜 LOG พื้นที่ไม่ปลอดภัย
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "ประวัติพื้นที่ไม่ปลอดภัย",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (unsafeLogs.isEmpty) const Text("ยังไม่มีข้อมูล"),
                      ...unsafeLogs.map(
                        (log) => Text(
                          "📍 ${log.nearestPlaceName} "
                          "| Lat: ${log.position.latitude.toStringAsFixed(5)}, "
                          "Lng: ${log.position.longitude.toStringAsFixed(5)} "
                          "| เวลา: ${log.time.hour}:${log.time.minute}:${log.time.second}",
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔹 Model ของสถานที่จริง
class RealPlace {
  final String name;
  final LatLng latLng;

  RealPlace(this.name, this.latLng);
}

/// 🔹 Model UnsafeLocation
class UnsafeLocation {
  final LatLng position;
  final DateTime time;
  final String nearestPlaceName;

  UnsafeLocation({
    required this.position,
    required this.time,
    required this.nearestPlaceName,
  });
}
