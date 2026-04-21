import 'package:flutter/material.dart';

import 'package:compass_go_project/widgets/profile_option.dart';
import 'package:compass_go_project/widgets/header_bar.dart';
import 'package:compass_go_project/widgets/back_button.dart';

class ProfileHomePage extends StatelessWidget {
  const ProfileHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ProfileOptions(text: "Profile", enabled: false),
                  const SizedBox(height: 16), // Spacing
                  ProfileOptions(
                    text: "Stats",
                    enabled: true,
                    onPressed: () {
                      Navigator.pushNamed(context, '/profile/stats');
                    },
                  ),
                  const SizedBox(height: 16),
                  ProfileOptions(text: "Settings", enabled: false),
                  const SizedBox(height: 16),
                  ProfileOptions(text: "Logout", enabled: false),
                ],
              ),
            ),
          ),

          const HeaderBar(title: "*User* Profile"),

          const MyBackButton(),
        ],
      ),
    );
  }
}
