// // lib/screens/health_status_screen.dart
// import 'package:flutter/material.dart';

// class HealthStatusScreen extends StatelessWidget {
//   const HealthStatusScreen({super.key});

//   // Hard-coded health JSON-style data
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
//     final lat = _healthData["lat"];
//     final lon = _healthData["lon"];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Health Status"),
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
//                   "Health Status (Hard-coded sample)",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 12),

//                 // Location
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Icon(Icons.location_on, color: Colors.redAccent),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         "Selected location from map (hard-coded now):\n"
//                         "Lat: $lat, Lon: $lon",
//                         style: const TextStyle(color: Colors.black87),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),

//                 const Text(
//                   "Health Conditions",
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 8),

//                 Wrap(
//                   spacing: 8,
//                   runSpacing: 8,
//                   children: [
//                     _conditionChip("Asthma", user["Asthma"] == 1),
//                     _conditionChip("Diabetes", user["Diabetes"] == 1),
//                     _conditionChip("Hypertension", user["Hypertension"] == 1),
//                     _conditionChip("Heart Disease", user["HeartDisease"] == 1),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   "Note: These values are from your model JSON.\n"
//                   "Later this screen can be updated live from your ML backend.",
//                   style: TextStyle(fontSize: 12, color: Colors.black54),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _conditionChip(String label, bool present) {
//     return Chip(
//       label: Text(label),
//       avatar: Icon(
//         present ? Icons.check_circle : Icons.cancel,
//         size: 18,
//         color: present ? Colors.redAccent : Colors.grey,
//       ),
//       backgroundColor: present ? Colors.red.shade50 : Colors.grey.shade200,
//     );
//   }
// }
// lib/screens/health_status_screen.dart
import 'package:flutter/material.dart';

class HealthStatusScreen extends StatefulWidget {
  const HealthStatusScreen({super.key});

  @override
  State<HealthStatusScreen> createState() => _HealthStatusScreenState();
}

class _HealthStatusScreenState extends State<HealthStatusScreen> {
  // Hard-coded IoT / wearable JSON-style data
  Map<String, dynamic> _iotData = {
    "dwell_min": 32.4,
    "revisit_7d": 1,
    "revisit_30d": 3,
    "hr_delta": 6.2,
    "hr_std": 5.1,
    "spo2": 97.1,
    "skin_temp_delta": 0.3,
    "mean_speed_kmph": 0.6,
    "steps": 210,
    "accel_std": 0.9,
    "crowd_idx": 0.35,
    "dwell_per_meter": 0.42,
    "rain_mm": 0.0,
    "weather_temp": 29.4,
    "time_of_day": 18.75,
    "weekend": 0,
  };

  // For prediction form
  final Map<String, TextEditingController> _controllers = {};
  bool _showForm = false;
  bool _hasPrediction = false;
  bool _isFavourable = true;
  String _predictionMessage = "";

  // Meta to control labels & order
  final List<Map<String, String>> _fieldsMeta = [
    {"id": "dwell_min", "label": "Dwell Time (min)"},
    {"id": "revisit_7d", "label": "Revisit (7 days)"},
    {"id": "revisit_30d", "label": "Revisit (30 days)"},
    {"id": "hr_delta", "label": "Heart Rate Δ"},
    {"id": "hr_std", "label": "Heart Rate Std"},
    {"id": "spo2", "label": "SpO₂ (%)"},
    {"id": "skin_temp_delta", "label": "Skin Temp Δ"},
    {"id": "mean_speed_kmph", "label": "Mean Speed (km/h)"},
    {"id": "steps", "label": "Steps"},
    {"id": "accel_std", "label": "Accel Std"},
    {"id": "crowd_idx", "label": "Crowd Index"},
    {"id": "dwell_per_meter", "label": "Dwell per Meter"},
    {"id": "rain_mm", "label": "Rain (mm)"},
    {"id": "weather_temp", "label": "Weather Temp (°C)"},
    {"id": "time_of_day", "label": "Time of Day (h)"},
    {"id": "weekend", "label": "Weekend (0/1)"},
  ];

  @override
  void initState() {
    super.initState();
    // Create controllers and pre-fill with current IoT data
    for (final meta in _fieldsMeta) {
      final id = meta["id"]!;
      _controllers[id] = TextEditingController(
        text: _iotData[id].toString(),
      );
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _onGetPredictionPressed() {
    setState(() {
      _showForm = true;
      _hasPrediction = false; // reset old prediction
    });
  }

  void _onSubmitPrediction() {
    // Update _iotData from controllers
    for (final meta in _fieldsMeta) {
      final id = meta["id"]!;
      final text = _controllers[id]!.text.trim();
      final value = double.tryParse(text);
      if (value != null) {
        _iotData[id] = value;
      }
    }

    // Simple demo risk logic (replace with real ML call later)
    final double crowdIdx = (_iotData["crowd_idx"] ?? 0).toDouble();
    final double temp = (_iotData["weather_temp"] ?? 0).toDouble();
    final double spo2 = (_iotData["spo2"] ?? 0).toDouble();
    final double steps = (_iotData["steps"] ?? 0).toDouble();
    final double rain = (_iotData["rain_mm"] ?? 0).toDouble();

    double riskScore = 0;

    if (crowdIdx > 0.6) riskScore += 2;
    if (temp > 32) riskScore += 1;
    if (spo2 < 95) riskScore += 2;
    if (rain > 5) riskScore += 1;
    if (steps > 2000) riskScore -= 0.5; // more walking → maybe more active

    final bool favourable = riskScore <= 2;

    setState(() {
      _isFavourable = favourable;
      _hasPrediction = true;
      _predictionMessage = favourable
          ? "This location looks favourable for the elder traveller\nbased on current wearable & environment data."
          : "This location may not be favourable.\nHigh risk due to crowd, weather or health indicators.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health & IoT Status"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Live IoT Snapshot =====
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
                      "Live IoT Snapshot",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Data from wearable / IoT device (hard-coded demo).\n"
                      "Later this will be updated from your real-time backend.",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 16),

                    // 🔹 Metrics in a responsive Wrap (instead of GridView)
                    LayoutBuilder(
                      builder: (context, constraints) {
                        // two cards per row with some spacing
                        final double itemWidth = (constraints.maxWidth - 8) / 2;
                        return Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _fieldsMeta.map((meta) {
                            final id = meta["id"]!;
                            final label = meta["label"]!;
                            final value = _iotData[id];
                            return SizedBox(
                              width: itemWidth,
                              child: _buildMetricCard(label, value),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ===== Get Prediction Button =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _onGetPredictionPressed,
                icon: const Icon(Icons.insights),
                label: const Text(
                  "Get Prediction (Favourable / Not)",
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

            if (_showForm) _buildPredictionForm(context),
            if (_hasPrediction) const SizedBox(height: 16),
            if (_hasPrediction) _buildPredictionResultCard(),
          ],
        ),
      ),
    );
  }

  // ===== Metric display card (one tile) =====
  Widget _buildMetricCard(String label, dynamic value) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // ===== Form for editing features and submitting prediction =====
  Widget _buildPredictionForm(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Adjust Data & Get Prediction",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "You can change sensor values (for testing) and submit.\n"
              "Later this will call your ML model API.",
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Column(
              children: _fieldsMeta.map((meta) {
                final id = meta["id"]!;
                final label = meta["label"]!;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: TextField(
                    controller: _controllers[id],
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: label,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      isDense: true,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _onSubmitPrediction,
                child: const Text("Submit & Predict"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Prediction result card =====
  Widget _buildPredictionResultCard() {
    final Color color = _isFavourable ? Colors.green : Colors.redAccent;
    final String statusText =
        _isFavourable ? "FAVOURABLE" : "NOT FAVOURABLE / HIGH RISK";

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Prediction Result",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  _isFavourable
                      ? Icons.check_circle_rounded
                      : Icons.warning_amber_rounded,
                  color: color,
                  size: 30,
                ),
                const SizedBox(width: 10),
                Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              _predictionMessage,
              style: const TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 8),
            const Text(
              "Note: Logic is a simple demo using crowd index, SpO₂, weather, rain, and steps.\n"
              "In your final system, this will be replaced with the ML model prediction\n"
              "using the same IoT features.",
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
