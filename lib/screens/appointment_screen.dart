import 'package:flutter/material.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF), // Light Figma background
      appBar: AppBar(
        title: const Text("My Appointment", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionHeader("Today"),
          const SizedBox(height: 15),
          _buildAppointmentCard(
            name: "Dr. David Garrison",
            specialty: "Consultation Eye",
            time: "10:00 AM",
            status: "Confirmed",
            statusColor: Colors.green,
          ),
          const SizedBox(height: 25),
          _buildSectionHeader("Next Month"),
          const SizedBox(height: 15),
          _buildAppointmentCard(
            name: "Dr. Andrea Morales",
            specialty: "Medical Check Up",
            time: "14 March 2026",
            status: "Pending",
            statusColor: Colors.orange,
          ),
          _buildAppointmentCard(
            name: "Dr. Michael Sands",
            specialty: "Diagnostic Heart",
            time: "23 March 2026",
            status: "Confirmed",
            statusColor: Colors.green,
          ),
        ],
      ),
    );
  }

  // Section Title Widget
  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
    );
  }

  // Professional Appointment Card
  Widget _buildAppointmentCard({
    required String name,
    required String specialty,
    required String time,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Doctor Small Avatar
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person, color: Color(0xFF4C6FFF)),
          ),
          const SizedBox(width: 15),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text("$specialty • $time", style: TextStyle(color: Colors.grey[600], fontSize: 13)),
              ],
            ),
          ),
          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}