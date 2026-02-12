import 'package:flutter/material.dart';
import '../models/doctors.dart';
import '../services/api_service.dart';

class DoctorListScreen extends StatelessWidget {
  const DoctorListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("Categories"),
                  const SizedBox(height: 15),
                  _buildCategoryList(),
                  const SizedBox(height: 25),
                  _buildSectionTitle("Top Doctor"),
                  const SizedBox(height: 15),
                  _buildDoctorList(), // API Data yahan aayega
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 30),
      decoration: const BoxDecoration(
        color: Color(0xFF4A5FD0),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Hey Ali ", style: TextStyle(color: Colors.white, fontSize: 18)),
          const Text("Find your favorite doctor!", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: "Search doctor",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.2),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              hintStyle: const TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const Text("See All", style: TextStyle(color: Colors.blueAccent)),
      ],
    );
  }

  Widget _buildCategoryList() {
    List<Map<String, dynamic>> cats = [
      {"name": "Cancer", "icon": Icons.science},
      {"name": "Urology", "icon": Icons.water_drop},
      {"name": "Heart", "icon": Icons.favorite},
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: cats.map((cat) => _buildCategoryItem(cat['name'], cat['icon'])).toList(),
    );
  }

  Widget _buildCategoryItem(String name, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: const Color(0xFFF3F6FF), borderRadius: BorderRadius.circular(15)),
      child: Row(children: [Icon(icon, color: Colors.blue), const SizedBox(width: 8), Text(name)]),
    );
  }

  Widget _buildDoctorList() {
    return FutureBuilder<List<Doctor>>(
      future: ApiService().fetchDoctors(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasData) {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) => _buildDoctorCard(snapshot.data![index]),
          );
        }
        return const Text("No Data");
      },
    );
  }

  Widget _buildDoctorCard(Doctor doc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(doc.imageUrl ,fit: BoxFit.cover),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doc.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(doc.specialty, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.star, color: Colors.orange, size: 20),
          Text(doc.rating.toString()),
        ],
      ),
    );
  }
}