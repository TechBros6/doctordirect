import 'package:flutter/material.dart';
import '../models/doctors.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final Doctor doctor;

  const DoctorDetailsScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Blue Curved Header with Image
            Stack(
              children: [
                Container(
                  height: 350,
                  decoration: const BoxDecoration(
                    color: Color(0xFF007FFF), // Bright Blue from image
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(80)),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                // Doctor Image and Stat Badges
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Row(
                    children: [
                      // Doctor Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.network(
                          doctor.imageUrl,
                          height: 250,
                          width: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20),
                      // Badges
                      Expanded(
                        child: Column(
                          children: [
                            _buildStatBadge("20+", "Exp. Years"),
                            const SizedBox(height: 10),
                            _buildStatBadge("300+", "Patients"),
                            const SizedBox(height: 10),
                            _buildStatBadge("5K", "Rating"),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Dr. ${doctor.name}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          Text(doctor.specialty, style: const TextStyle(color: Colors.blue, fontSize: 16)),
                        ],
                      ),
                      const CircleAvatar(backgroundColor: Color(0xFF007FFF), child: Icon(Icons.phone, color: Colors.white)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text("June 7, 2021", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  // Time Slots Grid
                  _buildTimeGrid(),
                  const SizedBox(height: 30),
                  // Bottom Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text("Back"),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF007FFF),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text("Set Location", style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatBadge(String value, String label) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildTimeGrid() {
    List<String> times = ["9:00 am", "10:30 am", "11:00 am", "12:30 pm", "4:00 pm", "6:00 pm"];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: times.map((time) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.blue.withOpacity(0.3)),
        ),
        child: Text(time, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
      )).toList(),
    );
  }
}