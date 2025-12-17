import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'grades_page.dart';
import 'schedule_page.dart';
import 'exams_page.dart';
import 'profile_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  final VoidCallback onToggleTheme;

  const HomePage({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: onToggleTheme,
          ),

          title: const Text(
            "MY SDU",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),

          actions: [
            IconButton(
              icon: const Icon(Icons.person),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfilePage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LoginPage(onToggleTheme: onToggleTheme),
                  ),
                  (_) => false,
                );
              },
            ),
          ],

          bottom: const TabBar(
            tabs: [
              Tab(text: "Grades"),
              Tab(text: "Schedule"),
              Tab(text: "Exams"),
            ],
          ),
        ),

        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: Theme.of(context).brightness == Brightness.light
                  ? const [
                      Color(0xFFF6F5FB),
                      Color(0xFFEDEAF6),
                    ]
                  : const [
                      Color(0xFF121212),
                      Color(0xFF1E1E1E),
                    ],
            ),
          ),
          child: const TabBarView(
            children: [
              GradesPage(),
              SchedulePage(),
              ExamsPage(),
            ],
          ),
        ),
      ),
    );
  }
}
