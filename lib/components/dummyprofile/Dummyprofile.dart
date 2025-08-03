import 'package:flutter/material.dart';

class DummyProfile extends StatelessWidget {
  const DummyProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Image Placeholder
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.white70,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Name
            const Text(
              'Rahul Sharma',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            // Age, Gender
            const SizedBox(height: 8),
            const Text(
              'Age: 28 | Male',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            // Details
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: const [
                    ProfileDetailRow(
                        label: 'Email', value: 'rahul.sharma@email.com'),
                    ProfileDetailRow(label: 'Phone', value: '+91 9876543210'),
                    ProfileDetailRow(
                        label: 'Location', value: 'Dehradun, Uttarakhand'),
                    ProfileDetailRow(
                        label: 'Occupation', value: 'Software Engineer'),
                    ProfileDetailRow(
                        label: 'Education', value: 'B.Tech, Computer Science'),
                    ProfileDetailRow(label: 'Religion', value: 'Hindu'),
                    ProfileDetailRow(label: 'Height', value: '5\'10"'),
                    ProfileDetailRow(label: 'Marital Status', value: 'Single'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const ProfileDetailRow({Key? key, required this.label, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
