
import 'package:flutter/material.dart';

class ClinicFinderScreen extends StatelessWidget {
  const ClinicFinderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Eye Clinic Finder',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade200,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF007BFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Map View', style: TextStyle(color: Colors.white)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('List View', style: TextStyle(color: Colors.black87)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: const [
                // Placeholder for map
                // In a real app, this would be a GoogleMap widget
                Image(image: AssetImage('assets/map_placeholder.png')),
                // Clinic List
                ClinicListItem(
                  name: 'Clunc Eye Nam',
                  address: 'Sural Desses 20183',
                  distance: '0.5 mi',
                ),
                ClinicListItem(
                  name: 'Clunc Eye Clinic',
                  address: 'Tural Siesa, Oupr',
                  distance: '0.5 mi',
                ),
                ClinicListItem(
                  name: 'Clunc Eye Nam',
                  address: 'Sural Sessa, 10143',
                  distance: '1.2 mi',
                ),
                ClinicListItem(
                  name: 'Clunc Eye Clinic Clinic',
                  address: 'Sural Sessa, Cupr',
                  distance: '1.2 mi',
                ),
                 ClinicListItem(
                  name: 'Clunc Eye Clinic Clinic',
                  address: 'Sural Sessa, Olup',
                  distance: '1.2 mi',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ClinicListItem extends StatelessWidget {
  final String name;
  final String address;
  final String distance;

  const ClinicListItem({
    super.key,
    required this.name,
    required this.address,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(address, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 5),
                  Text(distance, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.directions, color: Color(0xFF007BFF)),
                  onPressed: () {},
                ),
                const Text('Directions', style: TextStyle(color: Color(0xFF007BFF)))
              ],
            ),
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.call, color: Color(0xFF007BFF)),
                  onPressed: () {},
                ),
                const Text('Call', style: TextStyle(color: Color(0xFF007BFF)))
              ],
            ),
          ],
        ),
      ),
    );
  }
}


