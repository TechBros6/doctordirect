import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFFE3F2FD), // Light blue map-like color
            child: Center(
              child: Icon(
                Icons.map_rounded,
                size: 150,
                color: Colors.blue.withOpacity(0.2),
              ),
            ),
          ),

          _buildMapMarker(top: 250, left: 100, name: "Dr. Salinas"),
          _buildMapMarker(top: 420, left: 220, name: "Dr. Thomas"),
          _buildMapMarker(top: 180, left: 280, name: "Dr. Adam"),

          Positioned(
            top: 60,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Find in your location (Lahore)...",
                  prefixIcon: Icon(Icons.location_on, color: Color(0xFF4C6FFF)),
                  suffixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: _buildFloatingDoctorCard(),
          ),
        ],
      ),
    );
  }

  Widget _buildMapMarker({required double top, required double left, required String name}) {
    return Positioned(
      top: top,
      left: left,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
            ),
            child: Text(name, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          const Icon(Icons.location_on, color: Color(0xFF4C6FFF), size: 35),
        ],
      ),
    );
  }

  Widget _buildFloatingDoctorCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 20)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 60,
              height: 60,
              color: Colors.blue[50],
              child: const Icon(Icons.person, color: Colors.blue),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Dr. Thomas Smith", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Lahore • 0.8 km away", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}