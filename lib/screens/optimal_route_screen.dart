// lib/screens/optimal_route_screen.dart
import 'package:flutter/material.dart';

class OptimalRouteScreen extends StatefulWidget {
  const OptimalRouteScreen({super.key});

  @override
  State<OptimalRouteScreen> createState() => _OptimalRouteScreenState();
}

class _OptimalRouteScreenState extends State<OptimalRouteScreen>
    with SingleTickerProviderStateMixin {
  String? _mobility = "medium";
  String? _weather = "clear";
  String? _traffic = "medium";
  final TextEditingController _heartRateController = TextEditingController(text: "75");
  final TextEditingController _spo2Controller = TextEditingController(text: "98");
  final TextEditingController _bodyTempController = TextEditingController(text: "36.5");
  
  bool _isCalculating = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _heartRateController.dispose();
    _spo2Controller.dispose();
    _bodyTempController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _calculateOptimalRoute() {
    setState(() {
      _isCalculating = true;
    });

    // Simulate AI model calculation delay
    Future.delayed(const Duration(milliseconds: 1500), () {
      final heartRate = int.tryParse(_heartRateController.text) ?? 75;
      final spo2 = int.tryParse(_spo2Controller.text) ?? 98;
      final bodyTemp = double.tryParse(_bodyTempController.text) ?? 36.5;

      // AI logic simulation (will be replaced with actual AI model)
      String route = _determineOptimalRoute(
        mobility: _mobility!,
        weather: _weather!,
        traffic: _traffic!,
        heartRate: heartRate,
        spo2: spo2,
        bodyTemp: bodyTemp,
      );

      setState(() {
        _isCalculating = false;
      });
      
      _showRouteResultDialog(route);
    });
  }

  void _showRouteResultDialog(String route) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _getRouteColor(route),
                  _getRouteColor(route).withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with close button
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          "Recommended Route",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 48,
                        height: 48,
                        child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),
                    ],
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 20.0),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _getRouteIcon(route),
                          size: 80,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        route.toUpperCase().replaceAll("BY ", ""),
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "This route is optimized for\nyour safety and comfort",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: _getRouteColor(route),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            "Got it!",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _determineOptimalRoute({
    required String mobility,
    required String weather,
    required String traffic,
    required int heartRate,
    required int spo2,
    required double bodyTemp,
  }) {
    // AI model logic simulation
    // High priority: Health conditions
    if (spo2 < 95 || heartRate > 100 || bodyTemp > 37.5) {
      // Unstable health → need comfortable, accessible transport
      if (mobility == "low") return "by train";
      return "by car";
    }

    // Weather considerations
    if (weather == "storm" || weather == "rainy") {
      return "by car";
    }

    // Mobility-based decisions
    if (mobility == "low") {
      if (traffic == "low") return "by train";
      return "by car";
    } else if (mobility == "medium") {
      if (traffic == "low" && weather == "clear") return "by bus";
      return "by car";
    } else {
      // High mobility
      if (traffic == "high") {
        if (weather == "hot") return "by tuk tuk";
        return "by bicycle";
      }
      if (weather == "clear" && traffic == "low") return "by bicycle";
      return "by tuk tuk";
    }
  }

  IconData _getRouteIcon(String route) {
    switch (route) {
      case "by car":
        return Icons.directions_car;
      case "by train":
        return Icons.train;
      case "by bus":
        return Icons.directions_bus;
      case "by tuk tuk":
        return Icons.moped;
      case "by bicycle":
        return Icons.pedal_bike;
      default:
        return Icons.directions;
    }
  }

  Color _getRouteColor(String route) {
    switch (route) {
      case "by car":
        return Colors.blue;
      case "by train":
        return Colors.purple;
      case "by bus":
        return Colors.green;
      case "by tuk tuk":
        return Colors.orange;
      case "by bicycle":
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Optimal Route"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Card
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF006D77), Color(0xFF83C5BE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  color: Colors.transparent,
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.route,
                          size: 48,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Find Your Best Route",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Our AI will suggest the safest and most comfortable route based on your health and conditions",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Input Form
              const Text(
                "Your Information",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Mobility Dropdown
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.accessibility_new, color: Colors.teal),
                          const SizedBox(width: 8),
                          const Text(
                            "Mobility Level",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: _mobility,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                        ),
                        items: const [
                          DropdownMenuItem(value: "high", child: Text("High")),
                          DropdownMenuItem(value: "medium", child: Text("Medium")),
                          DropdownMenuItem(value: "low", child: Text("Low")),
                        ],
                        onChanged: (value) {
                          setState(() => _mobility = value);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Weather Dropdown
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.wb_sunny, color: Colors.amber),
                          const SizedBox(width: 8),
                          const Text(
                            "Weather Condition",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: _weather,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                        ),
                        items: const [
                          DropdownMenuItem(value: "clear", child: Text("Clear")),
                          DropdownMenuItem(value: "rainy", child: Text("Rainy")),
                          DropdownMenuItem(value: "storm", child: Text("Storm")),
                          DropdownMenuItem(value: "hot", child: Text("Hot")),
                        ],
                        onChanged: (value) {
                          setState(() => _weather = value);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Traffic Dropdown
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.traffic, color: Colors.red),
                          const SizedBox(width: 8),
                          const Text(
                            "Traffic Level",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: _traffic,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                        ),
                        items: const [
                          DropdownMenuItem(value: "low", child: Text("Low")),
                          DropdownMenuItem(value: "medium", child: Text("Medium")),
                          DropdownMenuItem(value: "high", child: Text("High")),
                        ],
                        onChanged: (value) {
                          setState(() => _traffic = value);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Health Metrics Row
              Row(
                children: [
                  Expanded(
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.favorite, color: Colors.red, size: 20),
                                const SizedBox(width: 4),
                                const Text(
                                  "Heart Rate",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _heartRateController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "bpm",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: Colors.grey.shade50,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.air, color: Colors.blue, size: 20),
                                const SizedBox(width: 4),
                                const Text(
                                  "SpO₂",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _spo2Controller,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "%",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: Colors.grey.shade50,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Body Temperature
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.thermostat, color: Colors.orange, size: 20),
                          const SizedBox(width: 4),
                          const Text(
                            "Body Temperature",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _bodyTempController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "°C",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Calculate Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isCalculating ? null : _calculateOptimalRoute,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006D77),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isCalculating
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search),
                            SizedBox(width: 8),
                            Text(
                              "Find Optimal Route",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

