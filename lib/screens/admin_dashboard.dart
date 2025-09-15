import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        centerTitle: true,
        automaticallyImplyLeading: false, // Prevents the back button on login
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implement logout functionality
              Navigator.of(context).popUntil((route) => route.isFirst);
              print('Admin logged out');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Admin!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Manage and monitor the organ donation system.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: <Widget>[
                _buildManagementCard(
                  context: context,
                  icon: Icons.person_add,
                  title: 'Manage Donors',
                  onTap: () {
                    // TODO: Navigate to Donor Management screen
                    print('Manage Donors tapped');
                  },
                ),
                _buildManagementCard(
                  context: context,
                  icon: Icons.group,
                  title: 'Manage Recipients',
                  onTap: () {
                    // TODO: Navigate to Recipient Management screen
                    print('Manage Recipients tapped');
                  },
                ),
                _buildManagementCard(
                  context: context,
                  icon: Icons.favorite,
                  title: 'Organ Inventory',
                  onTap: () {
                    // TODO: Navigate to Organ Inventory screen
                    print('Organ Inventory tapped');
                  },
                ),
                _buildManagementCard(
                  context: context,
                  icon: Icons.local_hospital,
                  title: 'Hospital Directory',
                  onTap: () {
                    // TODO: Navigate to Hospital Management screen
                    print('Hospital Directory tapped');
                  },
                ),
                _buildManagementCard(
                  context: context,
                  icon: Icons.search,
                  title: 'Match & Transfer',
                  onTap: () {
                    // TODO: Navigate to Match & Transfer screen
                    print('Match & Transfer tapped');
                  },
                ),
                _buildManagementCard(
                  context: context,
                  icon: Icons.bar_chart,
                  title: 'View Analytics',
                  onTap: () {
                    // TODO: Navigate to Analytics screen
                    print('View Analytics tapped');
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build a consistent management card
  Widget _buildManagementCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Theme.of(context).primaryColor),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}