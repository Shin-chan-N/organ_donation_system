import 'package:flutter/material.dart';

class DoctorDashboard extends StatelessWidget {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder data for the doctor
    const doctorName = "Dr. Emily Chen";
    const hospitalName = "City General Hospital";
    const pendingRequests = 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Dashboard'),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implement logout functionality
              Navigator.of(context).popUntil((route) => route.isFirst);
              print('Doctor logged out');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Welcome Section
            Text(
              'Welcome, $doctorName',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Connected to $hospitalName',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            // Pending Organ Transfer Requests Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pending Transfer Requests',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 20, thickness: 1),
                    Text(
                      'You have $pendingRequests pending requests for organ transfers.',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Navigate to organ transfer requests screen
                        print('View Requests button pressed');
                      },
                      icon: const Icon(Icons.send_and_archive),
                      label: const Text('View Requests'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Quick Actions Section
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: <Widget>[
                _buildActionCard(
                  icon: Icons.assignment,
                  title: 'Patient Records',
                  onTap: () {
                    // TODO: Navigate to patient records screen
                    print('Patient Records tapped');
                  },
                ),
                _buildActionCard(
                  icon: Icons.calendar_month,
                  title: 'Transplant Schedule',
                  onTap: () {
                    // TODO: Navigate to transplant schedule screen
                    print('Transplant Schedule tapped');
                  },
                ),
                _buildActionCard(
                  icon: Icons.search,
                  title: 'Organ Search',
                  onTap: () {
                    // TODO: Navigate to organ search screen
                    print('Organ Search tapped');
                  },
                ),
                _buildActionCard(
                  icon: Icons.local_hospital,
                  title: 'Hospital Details',
                  onTap: () {
                    // TODO: Navigate to hospital details screen
                    print('Hospital Details tapped');
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build action cards
  Widget _buildActionCard({required IconData icon, required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue[600]),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}