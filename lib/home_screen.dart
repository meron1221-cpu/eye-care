import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF007BFF), // Blue background from mockup
        title: const Row(
          children: [
            Icon(
              Icons.remove_red_eye_outlined,
              color: Colors.white,
            ), // Eye icon
            SizedBox(width: 8),
            Text(
              'EyeCare+',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          const Text(
            '#007BFF',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white), // Person icon
            onPressed: () {
              // TODO: Implement profile navigation
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white), // Logout icon
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              // ignore: use_build_context_synchronously
              context.go('/login');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              height:
                  150, // Adjust height as needed for the blue background area
              width: double.infinity,
              color: const Color(0xFF007BFF), // Blue background from mockup
              child:
                  const SizedBox.shrink(), // Empty container for the background
            ),
            Transform.translate(
              offset: const Offset(0, -75), // Adjust offset to move cards up
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.0,
                  mainAxisSpacing: 16.0,
                  children: <Widget>[
                    _buildFeatureCard(
                      context,
                      'Eye Exercises',
                      Icons.remove_red_eye_outlined,
                      () => context.go('/exercises'),
                    ),
                    _buildFeatureCard(
                      context,
                      'Reminders',
                      Icons.notifications_none,
                      () => context.go(
                        '/reminders',
                      ), // Assuming a reminders route
                    ),
                    _buildFeatureCard(
                      context,
                      'AI Diagnosis',
                      Icons.psychology_outlined,
                      () => context.go(
                        '/ai_diagnosis',
                      ), // Assuming an AI diagnosis route
                    ),
                    _buildFeatureCard(
                      context,
                      'Shop',
                      Icons.shopping_bag_outlined,
                      () => context.go('/shop'), // Assuming a shop route
                    ),
                    _buildFeatureCard(
                      context,
                      'Find Clinics',
                      Icons.location_on_outlined,
                      () => context.go('/clinics'), // Assuming a clinics route
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Ensures all items are visible
        selectedItemColor: const Color(0xFF007BFF), // Blue for selected item
        unselectedItemColor: Colors.grey, // Grey for unselected items
        currentIndex: 0, // Home is selected
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center_outlined),
            label: 'Exercises',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: 'Reminders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: 'Clinics',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/'); // Home
              break;
            case 1:
              context.go('/exercises'); // Exercises
              break;
            case 2:
              context.go('/reminders'); // Reminders
              break;
            case 3:
              context.go('/shop'); // Shop
              break;
            case 4:
              context.go('/clinics'); // Clinics
              break;
          }
        },
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4, // Add shadow to cards
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ), // Rounded corners
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 50,
              color: const Color(0xFF007BFF), // Blue icon color
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
