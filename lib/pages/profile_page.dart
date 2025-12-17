import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final String uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.data!.exists) {
            return const Center(child: Text('Profile data not found'));
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;

          final String name = data['name'] ?? '';
          final String surname = data['surname'] ?? '';
          final String course = data['course'] ?? '';
          final String avatarUrl = data['avatarUrl'] ??
              'https://i.imgur.com/BoN9kdC.png';

          final List friends =
              data['friends'] != null ? List.from(data['friends']) : [];
          final List groupmates =
              data['groupmates'] != null ? List.from(data['groupmates']) : [];

          return Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 32, horizontal: 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 55,
                          backgroundImage: NetworkImage(avatarUrl),
                        ),
                        const SizedBox(height: 20),

                        Text(
                          '$name $surname',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        Text(
                          course,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                          ),
                        ),

                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _profileButton(
                              context,
                              icon: Icons.people,
                              label: 'Friends',
                              list: friends,
                            ),
                            _profileButton(
                              context,
                              icon: Icons.group,
                              label: 'Groupmates',
                              list: groupmates,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _profileButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required List list,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      icon: Icon(icon),
      label: Text(label),
      onPressed: () => _showList(context, list, label),
    );
  }

  void _showList(BuildContext context, List list, String title) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: list.isEmpty
            ? const Text('No data available')
            : Column(
                mainAxisSize: MainAxisSize.min,
                children:
                    list.map<Widget>((e) => Text(e.toString())).toList(),
              ),
      ),
    );
  }
}
