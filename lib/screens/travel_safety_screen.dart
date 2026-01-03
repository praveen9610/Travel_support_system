// // lib/screens/travel_safety_screen.dart
// import 'package:flutter/material.dart';

// class TravelSafetyScreen extends StatelessWidget {
//   const TravelSafetyScreen({super.key});

//   // Same JSON-style data (can share with health later)
//   Map<String, dynamic> get _healthData => {
//         "lat": 8.3114,
//         "lon": 80.4037,
//         "user": {
//           "Age": 85,
//           "Asthma": 1,
//           "Diabetes": 1,
//           "Hypertension": 1,
//           "HeartDisease": 1,
//         }
//       };

//   @override
//   Widget build(BuildContext context) {
//     final user = _healthData["user"] as Map<String, dynamic>;
//     final int age = user["Age"] ?? 0;

//     // Simple demo logic (replace with ML prediction later)
//     final bool highRisk = age > 75 &&
//         (user["HeartDisease"] == 1 ||
//             user["Hypertension"] == 1 ||
//             user["Diabetes"] == 1);
//     final String statusText = highRisk ? "Unsafe / High Risk" : "Safe";
//     final Color statusColor = highRisk ? Colors.redAccent : Colors.green;
//     final String advice = highRisk
//         ? "Recommend low-intensity, short-distance tours with easy access to hospitals."
//         : "Suitable for normal elder-friendly tours with basic precautions.";

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Travel Safety"),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Card(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           elevation: 2,
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Travel Safety (Demo View)",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Row(
//                   children: [
//                     Icon(
//                       highRisk
//                           ? Icons.warning_amber_rounded
//                           : Icons.check_circle,
//                       color: statusColor,
//                       size: 28,
//                     ),
//                     const SizedBox(width: 10),
//                     Text(
//                       statusText,
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: statusColor,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   advice,
//                   style: const TextStyle(color: Colors.black87),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   "Note: This is a simple hard-coded rule.\n"
//                   "Later you can replace this with your ML model output\n"
//                   "(Safe / Unsafe + explanation from backend).",
//                   style: TextStyle(fontSize: 12, color: Colors.black54),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// lib/screens/travel_safety_screen.dart
import 'package:flutter/material.dart';

class TravelSafetyScreen extends StatefulWidget {
  const TravelSafetyScreen({super.key});

  @override
  State<TravelSafetyScreen> createState() => _TravelSafetyScreenState();
}

class _TravelSafetyScreenState extends State<TravelSafetyScreen> {
  // Hard-coded JSON-style data
  Map<String, dynamic> _healthData = {
    "lat": 8.3114,
    "lon": 80.4037,
    "user": {
      "Age": 85,
      "Asthma": 1,
      "Diabetes": 1,
      "Hypertension": 1,
      "HeartDisease": 1,
    }
  };

  String _selectedPlaceName = "Default location (from map)";
  bool _hasResult = false;
  bool _isHighRisk = false;

  Map<String, dynamic> get _user => _healthData["user"] as Map<String, dynamic>;

  void _openLocationPicker() async {
    // Simulated "Google Map" picker → bottom sheet with hard-coded places
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            const Text(
              "Select Location (Map Demo)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              "Later this will open Google Maps.\nNow select a sample location.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.location_city),
              title: const Text("Anuradhapura"),
              subtitle: const Text("Lat: 8.3114, Lon: 80.4037"),
              onTap: () {
                Navigator.pop<Map<String, dynamic>>(context, {
                  "name": "Anuradhapura",
                  "lat": 8.3114,
                  "lon": 80.4037,
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.location_city),
              title: const Text("Colombo"),
              subtitle: const Text("Lat: 6.9271, Lon: 79.8612"),
              onTap: () {
                Navigator.pop<Map<String, dynamic>>(context, {
                  "name": "Colombo",
                  "lat": 6.9271,
                  "lon": 79.8612,
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.location_city),
              title: const Text("Kandy"),
              subtitle: const Text("Lat: 7.2906, Lon: 80.6337"),
              onTap: () {
                Navigator.pop<Map<String, dynamic>>(context, {
                  "name": "Kandy",
                  "lat": 7.2906,
                  "lon": 80.6337,
                });
              },
            ),
            const SizedBox(height: 12),
          ],
        );
      },
    );

    if (result != null) {
      setState(() {
        _selectedPlaceName = result["name"] as String;
        _healthData = {
          ..._healthData,
          "lat": result["lat"],
          "lon": result["lon"],
        };
        _hasResult = false; // reset previous result
      });
    }
  }

  void _submitSafetyCheck() {
    final int age = _user["Age"] ?? 0;

    // Simple demo logic (replace with ML model later)
    final bool highRisk = age > 75 &&
        (_user["HeartDisease"] == 1 ||
            _user["Hypertension"] == 1 ||
            _user["Diabetes"] == 1);

    setState(() {
      _isHighRisk = highRisk;
      _hasResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lat = _healthData["lat"];
    final lon = _healthData["lon"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Travel Safety"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Traveller + Health Snapshot =====
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Traveller & Health Summary",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 26,
                          child: Icon(Icons.person, size: 30),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Elder Traveller",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Age: ${_user["Age"]} years",
                                style: const TextStyle(color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Health Conditions",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _conditionChip("Asthma", _user["Asthma"] == 1),
                        _conditionChip("Diabetes", _user["Diabetes"] == 1),
                        _conditionChip(
                            "Hypertension", _user["Hypertension"] == 1),
                        _conditionChip(
                            "Heart Disease", _user["HeartDisease"] == 1),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ===== Location (Map) Section =====
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Travel Location (Map Demo)",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _selectedPlaceName,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Lat: $lat, Lon: $lon",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          "Google Map preview (placeholder)\n"
                          "Later: integrate real Google Map for picking location.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _openLocationPicker,
                        icon: const Icon(Icons.map),
                        label: const Text("Select Location on Map"),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ===== Submit button =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submitSafetyCheck,
                icon: const Icon(Icons.check),
                label: const Text(
                  "Submit & Check Travel Safety",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ===== Result (Safe / Unsafe) =====
            if (_hasResult) _buildResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _conditionChip(String label, bool present) {
    return Chip(
      label: Text(label),
      avatar: Icon(
        present ? Icons.check_circle : Icons.cancel,
        size: 18,
        color: present ? Colors.redAccent : Colors.grey,
      ),
      backgroundColor: present ? Colors.red.shade50 : Colors.grey.shade200,
    );
  }

  Widget _buildResultCard() {
    final bool highRisk = _isHighRisk;
    final String statusText = highRisk ? "UNSAFE / HIGH RISK" : "SAFE";
    final Color statusColor = highRisk ? Colors.redAccent : Colors.green;
    final String advice = highRisk
        ? "Recommend low-intensity, short-distance tours with easy access to hospitals."
        : "Suitable for normal elder-friendly tours with basic precautions.";

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Result",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  highRisk
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle_rounded,
                  color: statusColor,
                  size: 30,
                ),
                const SizedBox(width: 10),
                Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              advice,
              style: const TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 8),
            const Text(
              "Note: This is a simple demo rule combining age + health.\n"
              "Later you can call your ML model API here with\n"
              "the selected lat/lon and user health profile.",
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
