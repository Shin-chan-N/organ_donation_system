import 'package:flutter/material.dart';

class RecipientDashboard extends StatelessWidget {
  const RecipientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder data for the recipient
    const recipientFirstName = "Jane";
    const recipientLastName = "Doe";
    const medicalCondition = "End-stage kidney disease";
    const waitingListRank = 23;
    const lastUpdateDate = "February 28, 2025";
    const recentMatch = "No recent matches found.";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipient Dashboard'),
        centerTitle: true,
        automaticallyImplyLeading: false, // Prevents the back button
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implement logout functionality
              Navigator.of(context).popUntil((route) => route.isFirst);
              print('Recipient logged out');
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
              'Hello, $recipientFirstName $recipientLastName!',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Here is your organ waiting list status.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            // Status Card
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
                      'Waiting List Status',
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
                          'Condition:',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          medicalCondition,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Your Rank:',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          '#$waitingListRank',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.blue),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Last Updated:',
                          style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                        ),
                        Text(
                          lastUpdateDate,
                          style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Recent Matches/Updates Card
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
                      'Recent Updates',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 20, thickness: 1),
                    Text(
                      recentMatch,
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Implement refresh logic
                        print('Refresh status button pressed');
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: const Text('Refresh Status'),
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
                  icon: Icons.assignment_ind,
                  title: 'My Profile',
                  onTap: () {
                    // TODO: Navigate to profile screen
                    print('My Profile tapped');
                  },
                ),
                _buildActionCard(
                  icon: Icons.local_hospital,
                  title: 'Hospital Info',
                  onTap: () {
                    // TODO: Navigate to hospital info screen
                    print('Hospital Info tapped');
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
                _buildActionCard(
                  icon: Icons.info_outline,
                  title: 'About Transplants',
                  onTap: () {
                    // TODO: Navigate to info screen
                    print('About Transplants tapped');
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