// // lib/screens/location_screen.dart
// import 'package:flutter/material.dart';

// class LocationScreen extends StatelessWidget {
//   const LocationScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: const [
//               SizedBox(height: 8),
//               Text(
//                 "Locations",
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 12),
//               Text(
//                 "Later you can show Sri Lanka map, nearby safe spots,\n"
//                 "and recommended cities for elders based on health.",
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// lib/screens/location_screen.dart
import 'package:flutter/material.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  bool _showEmergencyPanel = false;

  // Hardcoded hospital list (can move to dummy_data later)
  final List<Map<String, String>> _hospitals = [
    {
      "name": "National Hospital of Sri Lanka",
      "city": "Colombo",
      "note": "24/7 Emergency Care"
    },
    {
      "name": "Kandy General Hospital",
      "city": "Kandy",
      "note": "Central Province Main Hospital"
    },
    {
      "name": "Karapitiya Teaching Hospital",
      "city": "Galle",
      "note": "Southern Province Main Hospital"
    },
  ];

  void _onEmergencyPressed() {
    setState(() {
      _showEmergencyPanel = true;
    });
  }

  void _onNavigateHospital(Map<String, String> hospital) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Navigation to ${hospital['name']} will open here (Google Maps later).",
        ),
      ),
    );

    // 🔜 Later:
    // Use url_launcher to open a real Google Maps link with lat/long.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text(
                "Locations",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Later you can show Sri Lanka map, nearby safe spots,\n"
                "and recommended cities for elders based on health.",
              ),
              const SizedBox(height: 24),

              // 🚨 Emergency button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.emergency_share),
                  label: const Text(
                    "Emergency – Find Nearby Hospital",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _onEmergencyPressed,
                ),
              ),

              const SizedBox(height: 16),

              if (_showEmergencyPanel) ...[
                // Fake Google Map placeholder
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Text(
                      "Google Map preview (hardcoded UI)\n"
                      "Later: show real map with current location.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                const Text(
                  "Suggested Hospitals",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),

                // Hospitals list
                Expanded(
                  child: ListView.builder(
                    itemCount: _hospitals.length,
                    itemBuilder: (context, index) {
                      final hospital = _hospitals[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.local_hospital,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      hospital["name"] ?? "",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      hospital["city"] ?? "",
                                      style: const TextStyle(
                                        color: Colors.black54,
                                      ),
                                    ),
                                    if (hospital["note"] != null) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        hospital["note"]!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.black45,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              TextButton(
                                onPressed: () => _onNavigateHospital(hospital),
                                child: const Text("Navigate"),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
