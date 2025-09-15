import 'package:flutter/material.dart';

class DonorDashboard extends StatelessWidget {
  const DonorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder data for the donor
    const donorFirstName = "John";
    const donorLastName = "Doe";
    const lastDonationDate = "January 15, 2025";
    const donationStatus = "Ready for Transplant";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Donor Dashboard'),
        centerTitle: true,
        automaticallyImplyLeading: false, // Prevents the back button
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implement logout functionality
              Navigator.of(context).popUntil((route) => route.isFirst);
              print('User logged out');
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
              'Hello, $donorFirstName $donorLastName!',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Thank you for your life-saving contribution.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            // Donation Status Card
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
                      'Last Donation Status',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 20, thickness: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Date:',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          lastDonationDate,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Status:',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          donationStatus,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: donationStatus == "Ready for Transplant" ? Colors.green : Colors.orange,
                          ),
                        ),
                      ],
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
              physics: const NeverScrollableScrollPhysics(), // Disables inner grid scrolling
              children: <Widget>[
                _buildActionCard(
                  icon: Icons.history,
                  title: 'Donation History',
                  onTap: () {
                    // TODO: Navigate to donation history screen
                    print('Donation History tapped');
                  },
                ),
                _buildActionCard(
                  icon: Icons.person,
                  title: 'My Profile',
                  onTap: () {
                    // TODO: Navigate to profile screen
                    print('My Profile tapped');
                  },
                ),
                _buildActionCard(
                  icon: Icons.calendar_today,
                  title: 'Schedule Donation',
                  onTap: () {
                    // TODO: Navigate to schedule donation screen
                    print('Schedule Donation tapped');
                  },
                ),
                _buildActionCard(
                  icon: Icons.support_agent,
                  title: 'Contact Support',
                  onTap: () {
                    // TODO: Navigate to contact support screen
                    print('Contact Support tapped');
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